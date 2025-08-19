`timescale 1ns/1ps

module parallel_to_serial_tb;

  // ==== Tham số & tín hiệu ====
  localparam integer WIDTH = 8;

  reg                   clk;
  reg                   rst_n;
  reg                   load;
  reg                   shift_en;
  reg                   dir;
  reg  [WIDTH-1:0]      parallel_in;
  wire                  serial_out;

  // ==== DUT ====
  parallel_to_serial #(
    .WIDTH(WIDTH)
  ) dut (
    .clk(clk),
    .rst_n(rst_n),
    .load(load),
    .shift_en(shift_en),
    .dir(dir),
    .parallel_in(parallel_in),
    .serial_out(serial_out)
  );

  // ==== Clock 100 MHz (T=10ns) ====
  initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
  end

  // ==== Mô phỏng chính (không task/function) ====
  integer i;
  reg [WIDTH-1:0] ref_shift;
  reg exp_bit;

  initial begin
    `ifdef DUMPVCD
      $dumpfile("parallel_to_serial_tb.vcd");
      $dumpvars(0, parallel_to_serial_tb);
    `endif

    $display("=== START TEST (no task/function) ===");

    // --- Reset ---
    rst_n     = 1'b0;
    load      = 1'b0;
    shift_en  = 1'b0;
    dir       = 1'b0;
    parallel_in = {WIDTH{1'b0}};
    repeat (2) @(posedge clk);
    rst_n = 1'b1;
    @(posedge clk);

    // =========================
    // Test 1: MSB-first (dir=1)
    // =========================
    dir         = 1'b1;
    parallel_in = 8'b1011_0010; // 0xB2
    load        = 1'b1;
    @(posedge clk); // chốt dữ liệu vào DUT
    load        = 1'b0;

    // tham chiếu
    ref_shift   = parallel_in;

    // Kiểm tra trước mỗi lần shift, rồi shift
    for (i = 0; i < WIDTH; i = i + 1) begin
      // Check pre-shift bit (MSB)
      exp_bit = ref_shift[WIDTH-1];
      #1; // lệch khỏi cạnh clock để đọc ổn định
      if (serial_out !== exp_bit) begin
        $display("[%0t] ERROR T1 pre-shift i=%0d: serial_out=%0b expected=%0b ref=0x%0h",
                 $time, i, serial_out, exp_bit, ref_shift);
        $fatal;
      end else begin
        $display("[%0t] OK    T1 pre-shift i=%0d: serial_out=%0b ref=0x%0h",
                 $time, i, serial_out, ref_shift);
      end

      // Phát xung shift_en một chu kỳ
      shift_en = 1'b1;
      @(posedge clk);
      shift_en = 1'b0;

      // Cập nhật mô hình tham chiếu theo DUT (dir=1: dịch trái, đôn 1 ở LSB)
      ref_shift = {ref_shift[WIDTH-2:0], 1'b1};
    end

    // =========================
    // Test 2: LSB-first (dir=0)
    // =========================
    dir         = 1'b0;
    parallel_in = 8'b0101_1100; // 0x5C
    load        = 1'b1;
    @(posedge clk);
    load        = 1'b0;

    ref_shift   = parallel_in;

    for (i = 0; i < WIDTH; i = i + 1) begin
      // Check pre-shift bit (LSB)
      exp_bit = ref_shift[0];
      #1;
      if (serial_out !== exp_bit) begin
        $display("[%0t] ERROR T2 pre-shift i=%0d: serial_out=%0b expected=%0b ref=0x%0h",
                 $time, i, serial_out, exp_bit, ref_shift);
        $fatal;
      end else begin
        $display("[%0t] OK    T2 pre-shift i=%0d: serial_out=%0b ref=0x%0h",
                 $time, i, serial_out, ref_shift);
      end

      // Shift một chu kỳ
      shift_en = 1'b1;
      @(posedge clk);
      shift_en = 1'b0;

      // Cập nhật tham chiếu (dir=0: dịch phải, đôn 1 ở MSB)
      ref_shift = {1'b1, ref_shift[WIDTH-1:1]};
    end

    // =========================
    // Test 3: MSB-first, toàn 0
    // =========================
    dir         = 1'b1;
    parallel_in = {WIDTH{1'b0}};
    load        = 1'b1;
    @(posedge clk);
    load        = 1'b0;

    ref_shift   = parallel_in;

    for (i = 0; i < WIDTH; i = i + 1) begin
      exp_bit = ref_shift[WIDTH-1];
      #1;
      if (serial_out !== exp_bit) begin
        $display("[%0t] ERROR T3 pre-shift i=%0d: serial_out=%0b expected=%0b ref=0x%0h",
                 $time, i, serial_out, exp_bit, ref_shift);
        $fatal;
      end else begin
        $display("[%0t] OK    T3 pre-shift i=%0d: serial_out=%0b ref=0x%0h",
                 $time, i, serial_out, ref_shift);
      end
      shift_en = 1'b1;
      @(posedge clk);
      shift_en = 1'b0;
      ref_shift = {ref_shift[WIDTH-2:0], 1'b1}; // đôn 1 theo DUT
    end

    // =========================
    // Test 4: LSB-first, toàn 1
    // =========================
    dir         = 1'b0;
    parallel_in = {WIDTH{1'b1}};
    load        = 1'b1;
    @(posedge clk);
    load        = 1'b0;

    ref_shift   = parallel_in;

    for (i = 0; i < WIDTH; i = i + 1) begin
      exp_bit = ref_shift[0];
      #1;
      if (serial_out !== exp_bit) begin
        $display("[%0t] ERROR T4 pre-shift i=%0d: serial_out=%0b expected=%0b ref=0x%0h",
                 $time, i, serial_out, exp_bit, ref_shift);
        $fatal;
      end else begin
        $display("[%0t] OK    T4 pre-shift i=%0d: serial_out=%0b ref=0x%0h",
                 $time, i, serial_out, ref_shift);
      end
      shift_en = 1'b1;
      @(posedge clk);
      shift_en = 1'b0;
      ref_shift = {1'b1, ref_shift[WIDTH-1:1]}; // đôn 1 theo DUT
    end

    $display("=== ALL TESTS PASSED (no task/function) ===");
    #20;
    $finish;
  end

endmodule
