`timescale 1ns/1ps

module alu_tb;
 
  localparam OPCODE_SIZE = 2;
  localparam OP_SIZE     = 4;

  reg  [OP_SIZE-1:0]      opA, opB;
  reg  [OPCODE_SIZE-1:0]  opcode;
  reg                     Cin;
  reg                     sel_not;

  wire [OP_SIZE-1:0]      result;
  wire                    carry_out;

  // DUT
  alu #(.OPCODE_SIZE(OPCODE_SIZE), .OP_SIZE(OP_SIZE)) dut (
    .opA(opA), .opB(opB),
    .opcode(opcode),
    .Cin(Cin),
    .sel_not(sel_not),
    .result(result),
    .carry_out(carry_out)
  );

  integer errors = 0;
  integer total  = 0;

  // VCD (dành cho GTKWave, ModelSim hỗ trợ wlf riêng)
  initial begin
    $dumpfile("alu_tb.vcd");
    $dumpvars(0, alu_tb);
  end

  // Quét toàn bộ không gian đầu vào và tự kiểm
  initial begin
    errors = 0;
    total  = 0;

    for (integer a = 0; a < (1<<OP_SIZE); a = a + 1) begin
      for (integer b = 0; b < (1<<OP_SIZE); b = b + 1) begin
        for (integer cin_i = 0; cin_i < 2; cin_i = cin_i + 1) begin
          for (integer sn = 0; sn < 2; sn = sn + 1) begin
            for (integer opc = 0; opc < (1<<OPCODE_SIZE); opc = opc + 1) begin
              // Gán kích thích
              opA      = a[OP_SIZE-1:0];
              opB      = b[OP_SIZE-1:0];
              Cin      = cin_i[0];
              sel_not  = sn[0];
              opcode   = opc[OPCODE_SIZE-1:0];

              #1; // đợi tổ hợp ổn định

              // Mô hình vàng tính kỳ vọng (không dùng function)
              reg [OP_SIZE-1:0] exp_res;
              reg               exp_carry;

              case (opcode)
                2'b00: begin : ADD_MODEL
                  // Cộng với Cin, lấy carry ra
                  reg [OP_SIZE:0] wide_sum;
                  wide_sum = {1'b0, opA} + {1'b0, opB} + Cin;
                  exp_res   = wide_sum[OP_SIZE-1:0];
                  exp_carry = wide_sum[OP_SIZE]; // carry-out
                end

                2'b01: begin : SUB_MODEL
                  // Trừ: exp_res = opA - opB; exp_carry = borrow
                  // Định nghĩa borrow = (opA < opB)
                  reg [OP_SIZE:0] wide_diff;
                  wide_diff = {1'b0, opA} - {1'b0, opB};
                  exp_res   = wide_diff[OP_SIZE-1:0];
                  exp_carry = (opA < opB); // Nếu subtractor của bạn xuất "sign" khác, hãy sửa dòng này
                end

                2'b10: begin : NOT_MODEL
                  exp_res   = sel_not ? ~opA : ~opB;
                  exp_carry = 1'b0;
                end

                2'b11: begin : AND_MODEL
                  exp_res   = opA & opB;
                  exp_carry = 1'b0;
                end

                default: begin
                  exp_res   = {OP_SIZE{1'b0}};
                  exp_carry = 1'b0;
                end
              endcase

              total = total + 1;

              // So khớp
              if (result !== exp_res || carry_out !== exp_carry) begin
                errors = errors + 1;
                $display("MISMATCH @ a=%0d (0x%0h) b=%0d (0x%0h) Cin=%0b sel_not=%0b opcode=%02b | DUT: res=%0h c=%0b | EXP: res=%0h c=%0b",
                          a, a[OP_SIZE-1:0], b, b[OP_SIZE-1:0], Cin, sel_not, opcode,
                          result, carry_out, exp_res, exp_carry);
              end
            end
          end
        end
      end
    end

    $display("DONE. Total cases: %0d, Errors: %0d", total, errors);
    if (errors == 0) $display("✅ Tất cả test PASS!");
    else             $display("❌ Có lỗi. Kiểm tra log ở trên.");

    #5;
    $finish;
  end

endmodule


// ========================= Optional dummy models =========================
// Bật `define USE_DUMMY_ADD_SUB` ở đầu file nếu bạn chưa có adder/subtractor.
// Chỉ để mô phỏng nhanh, KHÔNG dùng cho tổng hợp!
`ifdef USE_DUMMY_ADD_SUB
module adder #(parameter OP_SIZE = 4) (
  input  [OP_SIZE-1:0] opA, opB,
  input                Cin,
  output [OP_SIZE-1:0] res,
  output               overflow
);
  wire [OP_SIZE:0] wide = {1'b0, opA} + {1'b0, opB} + Cin;
  assign res      = wide[OP_SIZE-1:0];
  assign overflow = wide[OP_SIZE];
endmodule

module subtractor #(parameter OP_SIZE = 4) (
  input  [OP_SIZE-1:0] opA, opB,
  output [OP_SIZE-1:0] res,
  output               sign
);
  wire [OP_SIZE:0] wide = {1'b0, opA} - {1'b0, opB};
  assign res  = wide[OP_SIZE-1:0];
  // Ở đây gán "sign" = borrow = (opA < opB). Nếu module thật của bạn xuất MSB dấu, hãy đổi lại.
  assign sign = (opA < opB);
endmodule
`endif
