`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/30/2025 10:12:28 PM
// Design Name: 
// Module Name: csa_tb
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


module csa_tb();
reg [3:0]A,B,C;
wire [4:0]Sum;
wire Cout;
wire [5:0]OUT;
carry_save_adder uut(A,B,C,Sum,Cout,OUT);
initial 
begin 
A=1001;B=1000;C=1100; #10;
A=1011;B=1000;C=1101; #10;
A=0001;B=0100;C=0010; #10;
A=1000;B=1001;C=0100; #10;
$finish;
end
endmodule
