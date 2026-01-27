`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Amer Salem
// 
// Create Date: 01/22/2026 03:50:26 PM
// Design Name: 
// Module Name: rom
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


module rom (
    data_out, addr, enable, clk
    );
    output logic [7:0] data_out;
    input logic [7:0] addr;
    input logic enable;
    input clk;

    logic [7:0] memory [0:7];

    initial begin
        memory[0] = 8'hFF;
        memory[1] = 8'h32;
        memory[2] = 8'h2A;
        memory[3] = 8'h9D;
        memory[4] = 8'h18;
        memory[5] = 8'hAA;
        memory[6] = 8'hC5;
        memory[7] = 8'h4E;
    end

always_ff @(posedge clk) begin
    if (!enable) begin
        data_out <= 8'h00;
    end else begin
        unique case (addr)
            8'b0000_0001: data_out <= memory[0];
            8'b0000_0010: data_out <= memory[1];
            8'b0000_0100: data_out <= memory[2];
            8'b0000_1000: data_out <= memory[3];
            8'b0001_0000: data_out <= memory[4];
            8'b0010_0000: data_out <= memory[5];
            8'b0100_0000: data_out <= memory[6];
            8'b1000_0000: data_out <= memory[7];
            default:      data_out <= 8'h00;
        endcase
    end
end

endmodule
