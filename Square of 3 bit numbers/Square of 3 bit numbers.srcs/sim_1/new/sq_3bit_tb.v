`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/30/2025 11:15:28 PM
// Design Name: 
// Module Name: sq_3bit_tb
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


module sq_3bit_tb();
reg [2:0]IN;
wire [5:0]OUT;
sqaures_3bit uut(IN,OUT);
initial
begin
IN = 3'b000; #10;
IN = 3'b001; #10;
IN = 3'b010; #10;
IN = 3'b011; #10;
IN = 3'b100; #10;
IN = 3'b101; #10;
IN = 3'b110; #10;
IN = 3'b111; #10;

$finish;
end
endmodule
