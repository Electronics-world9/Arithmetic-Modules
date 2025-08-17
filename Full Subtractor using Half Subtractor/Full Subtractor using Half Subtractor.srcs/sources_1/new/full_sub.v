`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/04/2025 08:52:55 PM
// Design Name: 
// Module Name: full_sub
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


module full_sub(input A,B,Bin,output Diff,Bout);
wire w1,w2,w3;
half_subtractor h1(A,B,w1,w2);
half_subtractor h2(w1,Bin,Diff,w3);
assign Bout = w2|w3;
endmodule
