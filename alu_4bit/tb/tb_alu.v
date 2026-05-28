`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.05.2026 21:47:24
// Design Name: 
// Module Name: tb_alu
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_alu;
  reg  [3:0] A, B;
  reg  [2:0] opcode;
  wire [3:0] result;
  wire       carry_out;

  alu_4bit dut (
    .A(A), .B(B), .opcode(opcode),
    .result(result), .carry_out(carry_out)
  );

  initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0, tb_alu);

    // ADD: 5 + 3 = 8
    A=4'd5;  B=4'd3;  opcode=3'b000; #10;
    $display("ADD  5+3=%0d carry=%b", result, carry_out);

    // ADD overflow: 15 + 1 = 0, carry=1
    A=4'd15; B=4'd1;  opcode=3'b000; #10;
    $display("ADD  15+1=%0d carry=%b", result, carry_out);

    // SUB: 9 - 4 = 5
    A=4'd9;  B=4'd4;  opcode=3'b001; #10;
    $display("SUB  9-4=%0d", result);

    // AND: 1010 & 1100 = 1000
    A=4'b1010; B=4'b1100; opcode=3'b010; #10;
    $display("AND  = %b", result);

    // OR: 1010 | 0101 = 1111
    A=4'b1010; B=4'b0101; opcode=3'b011; #10;
    $display("OR   = %b", result);

    // XOR: 1111 ^ 1010 = 0101
    A=4'b1111; B=4'b1010; opcode=3'b100; #10;
    $display("XOR  = %b", result);

    // NOT A: ~1010 = 0101
    A=4'b1010; opcode=3'b101; #10;
    $display("NOT  = %b", result);

    $display("Simulation complete.");
    $finish;
  end
endmodule
