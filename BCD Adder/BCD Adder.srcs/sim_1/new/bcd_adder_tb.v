`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/23/2025 08:34:52 PM
// Design Name: 
// Module Name: bcd_adder_tb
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


module bcd_adder_tb();
wire [3:0]Sum, Cout;
reg [3:0]A;
reg [3:0]B;
reg Cin;

bcd_adder uut(A,B,Cin,Cout,Sum);

initial begin
A= 1001; B= 1000; Cin =0; #10;
A= 1011; B= 0000; Cin =1; #10;
A= 1000; B= 0010; Cin =1; #10;
A= 0101; B= 1000; Cin =0; #10;
A= 0011; B= 1000; Cin =1; #10;
A= 0111; B= 1000; Cin =0; #10;
A= 1001; B= 0111; Cin =1; #10;

$finish;
end

endmodule
