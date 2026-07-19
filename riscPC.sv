module riscPC (clk, reset, pcNext, pcCurrent);

  input logic clk, reset;
  input logic [31:0] pcNext;
  output logic [31:0] pcCurrent;

  always_ff @(posedge clk)
    begin
      if (reset) 
        pcCurrent <= 32'h00000000; // Reseeting to the start of memory
      else
        pcCurrent <= pcNext; // Next PC Address after clk cycle
  end
  
endmodule
