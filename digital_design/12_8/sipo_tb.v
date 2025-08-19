`timescale 1ns/1ps

module serial_to_parallel_tb;
  localparam WIDTH = 8;

  reg                     clk = 0;
  reg                     rst_n;
  reg                     load;
  reg                     shift_en;
  reg                     serial_in;
  wire [WIDTH-1:0]        parallel_out;
  wire                    valid;

  // DUT
  serial_to_parallel #(.WIDTH(WIDTH)) dut (
    .clk(clk),
    .rst_n(rst_n),
    .load(load),
    .shift_en(shift_en),
    .serial_in(serial_in),
    .parallel_out(parallel_out),
    .valid(valid)
  );

  // Clock 100MHz
  always #5 clk = ~clk;

  // Stimulus 
  integer i;
  reg [WIDTH-1:0] word;

  initial begin
    // ========== RESET ==========
    rst_n     = 0;
    load      = 0;
    shift_en  = 0;
    serial_in = 0;
    repeat (3) @(posedge clk);
    rst_n     = 1;
    @(posedge clk);

    // ================= TC1: Gửi 0xA5 (MSB->LSB), liền mạch =================
    word = 8'hA5;  // 1010_0101
    for (i = WIDTH-1; i >= 0; i = i - 1) begin
      @(negedge clk);
      serial_in = word[i];
      shift_en  = 1'b1;
      @(posedge clk); // dịch tại cạnh này
    end
    // hạ shift_en
    @(negedge clk);
    shift_en = 1'b0;

    // kiểm tra ngay sau dịch đủ WIDTH bit
    #1;
    if (valid !== 1'b1) $error("[%0t] TC1: EXPECT valid=1 khi đủ 8 bit", $time);
    if (parallel_out !== word)
      $error("[%0t] TC1: parallel_out sai. Expect 0x%0h, got 0x%0h", $time, word, parallel_out);
    @(posedge clk);
    if (valid !== 1'b0) $error("[%0t] TC1: valid phải quay về 0 sau 1 chu kỳ", $time);

    // ========== TC2: Gửi liên tiếp 2 khung: 0x3C rồi 0xF0 ==========
    // 2a) 0x3C
    word = 8'h3C;
    for (i = WIDTH-1; i >= 0; i = i - 1) begin
      @(negedge clk);
      serial_in = word[i];
      shift_en  = 1'b1;
      @(posedge clk);
    end
    @(negedge clk) shift_en = 1'b0;
    #1;
    if (valid !== 1'b1) $error("[%0t] TC2a: EXPECT valid=1", $time);
    if (parallel_out !== word)
      $error("[%0t] TC2a: parallel_out sai. Expect 0x%0h, got 0x%0h", $time, word, parallel_out);
    @(posedge clk);
    if (valid !== 1'b0) $error("[%0t] TC2a: valid phải về 0", $time);

    // 2b) 0xF0
    word = 8'hF0;
    for (i = WIDTH-1; i >= 0; i = i - 1) begin
      @(negedge clk);
      serial_in = word[i];
      shift_en  = 1'b1;
      @(posedge clk);
    end
    @(negedge clk) shift_en = 1'b0;
    #1;
    if (valid !== 1'b1) $error("[%0t] TC2b: EXPECT valid=1", $time);
    if (parallel_out !== word)
      $error("[%0t] TC2b: parallel_out sai. Expect 0x%0h, got 0x%0h", $time, word, parallel_out);
    @(posedge clk);
    if (valid !== 1'b0) $error("[%0t] TC2b: valid phải về 0", $time);

    // ========== TC3: Chèn khoảng nghỉ giữa các bit (shift_en=0) ==========
    // dùng từ 0x55, mỗi bit nghỉ 2 chu kỳ
    word = 8'h55; // 0101_0101
    for (i = WIDTH-1; i >= 0; i = i - 1) begin
      @(negedge clk);
      serial_in = word[i];
      shift_en  = 1'b1;
      @(posedge clk);   // dịch 1 bit
      @(negedge clk);
      shift_en  = 1'b0; // nghỉ 2 chu kỳ
      @(posedge clk);
      @(posedge clk);
    end
    #1;
    if (valid !== 1'b1) $error("[%0t] TC3: EXPECT valid=1", $time);
    if (parallel_out !== word)
      $error("[%0t] TC3: parallel_out sai. Expect 0x%0h, got 0x%0h", $time, word, parallel_out);
    @(posedge clk);
    if (valid !== 1'b0) $error("[%0t] TC3: valid phải về 0", $time);

    // ========== TC4: Dùng load giữa chừng để hủy khung dở ==========
    // đẩy 4 bit đầu của 0xDE rồi 'load', sau đó đẩy đủ 8 bit của 0xBE
    // -> chỉ khung 0xBE hợp lệ
    word = 8'hDE;
    // 4 bit đầu
    for (i = WIDTH-1; i >= WIDTH-4; i = i - 1) begin
      @(negedge clk);
      serial_in = word[i];
      shift_en  = 1'b1;
      @(posedge clk);
    end
    // phát load 1 chu kỳ để reset bộ thu
    @(negedge clk) begin
      shift_en = 1'b0;
      load     = 1'b1;
    end
    @(posedge clk);
    @(negedge clk) load = 1'b0;

    // đẩy khung hoàn chỉnh mới 0xBE
    word = 8'hBE;
    for (i = WIDTH-1; i >= 0; i = i - 1) begin
      @(negedge clk);
      serial_in = word[i];
      shift_en  = 1'b1;
      @(posedge clk);
    end
    @(negedge clk) shift_en = 1'b0;
    #1;
    if (valid !== 1'b1) $error("[%0t] TC4: EXPECT valid=1", $time);
    if (parallel_out !== word)
      $error("[%0t] TC4: parallel_out sai. Expect 0x%0h, got 0x%0h", $time, word, parallel_out);
    @(posedge clk);
    if (valid !== 1'b0) $error("[%0t] TC4: valid phải về 0", $time);

    // ========== Kết thúc ==========
    $display("=== TEST DONE ===");
    #20;
    $finish;
  end

endmodule
