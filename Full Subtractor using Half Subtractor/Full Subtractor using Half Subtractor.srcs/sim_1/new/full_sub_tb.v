`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/04/2025 09:19:55 PM
// Design Name: 
// Module Name: full_sub_tb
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


module full_sub_tb();
reg A,B,Bin;
wire Diff,Bout;
ful_sub uut(A,B,Bin,Diff,Bout);
initial
begin
A=0;B=0;Bin=0;#10;
A=0;B=0;Bin=1;#10;
A=0;B=1;Bin=0;#10;
A=0;B=1;Bin=1;#10;
A=1;B=0;Bin=0;#10;
A=1;B=0;Bin=1;#10;
A=1;B=1;Bin=0;#10;
A=1;B=1;Bin=1;#10;
$finish;
end
endmodule
