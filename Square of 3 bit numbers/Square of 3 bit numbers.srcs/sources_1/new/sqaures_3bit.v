`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/30/2025 10:31:48 PM
// Design Name: 
// Module Name: sqaures_3bit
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


module sqaures_3bit(
    input [2:0] IN,
    output [5:0] OUT
    );
    assign OUT[5] = IN[2] & IN[1];
    assign OUT[4] = (IN[2] & (~IN[1])) | (IN[2] & IN[0]);
    assign OUT[3] = IN[0] & (IN[2] ^ IN[1]);
    assign OUT[2] = IN[1] & (~IN[0]);
    assign OUT[1] = 1'b0;
    assign OUT[0] = IN[0];
endmodule
