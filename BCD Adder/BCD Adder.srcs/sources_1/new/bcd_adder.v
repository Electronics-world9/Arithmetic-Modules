`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/23/2025 07:58:11 PM
// Design Name: 
// Module Name: bcd_adder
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


module bcd_adder(
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output Cout,
    output [3:0] Sum
    );
    reg cout_temp; reg [4:0]sum_temp;
    always @(*)begin
    sum_temp= A+B+Cin;
    if(sum_temp > 9)
    begin
    sum_temp = sum_temp + 6;
    cout_temp = sum_temp[4];
    end
    else
    sum_temp = sum_temp[3:0];
    cout_temp = sum_temp[4];
    end
    assign Sum = sum_temp;
    assign Cout = cout_temp;
endmodule
