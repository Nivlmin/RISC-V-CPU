module riscPC (clk, reset, pcNext, pcCurrent)

  input wire clk, reset;
  input wire [31:0] pcNext;
  output reg [31:0] pcCurrent;

  always @(posedge clk or posedge reset)
    begin
      if (reset) begin
        pcCurrent <= 32'h00000000; // Reseeting to the start of memory
      end
      else begin
        pcCurrent <= pcNext; // Next PC Address after clk cycle
      end
    end
endmodule
