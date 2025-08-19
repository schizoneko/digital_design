`timescale 1ns/1ps
`include "alu_top.v"
`include "alu.v"
`include "fa_1b.v"
`include "bcd_to_led.v"
`include "adder.v"
`include "subtractor.v"

module alu_top_tb;

  // Tham số khớp với DUT
  localparam OPCODE_SIZE = 2;
  localparam OP_SIZE     = 4;

  // Kích thích
  reg  [OP_SIZE-1:0]      opA, opB;
  reg  [OPCODE_SIZE-1:0]  opcode;
  reg                     Cin;
  reg                     sel_not;

  // Quan sát
  wire [6:0] led0, led1;

  // DUT
  alu_top #(
    .OPCODE_SIZE(OPCODE_SIZE),
    .OP_SIZE(OP_SIZE)
  ) dut (
    .opA(opA),
    .opB(opB),
    .opcode(opcode),
    .Cin(Cin),
    .sel_not(sel_not),
    .led0(led0),
    .led1(led1)
  );

  // Task áp giá trị & chờ ổn định
  task automatic apply_vec(
    input [OP_SIZE-1:0] a,
    input [OP_SIZE-1:0] b,
    input [OPCODE_SIZE-1:0] op,
    input cin_i,
    input sel_not_i
  );
  begin
    opA      = a;
    opB      = b;
    opcode   = op;
    Cin      = cin_i;
    sel_not  = sel_not_i;
    #2; // chờ lan truyền
    // In ra: thời gian, input, opcode, Cin, sel_not, và các tín hiệu nội bộ của DUT
    $display("[%0t] opA=%0d(0x%0h) opB=%0d(0x%0h) opcode=%0d Cin=%0b sel_not=%0b | result=0x%0h carry_out=%0b | led0=%b led1=%b",
              $time, opA, opA, opB, opB, opcode, Cin, sel_not,
              dut.result, dut.carry_out, led0, led1);
  end
  endtask

  // Sinh test
  integer i;
  initial begin
    // Ghi sóng
    $dumpfile("alu_top_tb.vcd");
    $dumpvars(0, alu_top_tb);

    // Khởi tạo
    opA = 0; opB = 0; opcode = 0; Cin = 0; sel_not = 0;
    #5;

    // Một vài ca cơ bản
    apply_vec(4'd0,  4'd0,  2'd0, 1'b0, 1'b0);
    apply_vec(4'd1,  4'd1,  2'd0, 1'b0, 1'b0);
    apply_vec(4'd9,  4'd8,  2'd0, 1'b0, 1'b0);
    apply_vec(4'd15, 4'd1,  2'd0, 1'b1, 1'b0);

    // Quét theo opcode với vài cặp dữ liệu góc
    for (i = 0; i < (1<<OPCODE_SIZE); i = i + 1) begin
      apply_vec(4'd3,  4'd5,  i[OPCODE_SIZE-1:0], 1'b0, 1'b0);
      apply_vec(4'd7,  4'd9,  i[OPCODE_SIZE-1:0], 1'b1, 1'b0);
      apply_vec(4'd10, 4'd10, i[OPCODE_SIZE-1:0], 1'b0, 1'b1);
      apply_vec(4'd15, 4'd15, i[OPCODE_SIZE-1:0], 1'b1, 1'b1);
    end

    // Quét toàn bộ opA cho một opB cố định để xem carry/LED
    opB = 4'd9;
    opcode = 2'd0;  // nếu opcode=0 là cộng (tùy vào thiết kế ALU của bạn)
    Cin = 1'b0; sel_not = 1'b0;
    for (i = 0; i < (1<<OP_SIZE); i = i + 1) begin
      apply_vec(i[OP_SIZE-1:0], opB, opcode, Cin, sel_not);
    end

    // Kết thúc
    #10;
    $display("Testbench finished.");
    $finish;
  end

endmodule
