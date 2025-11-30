// gcd_datapath.v
// Datapath for GCD

module datapath(lt, gt, eq,data_in,ldA, ldB, sel1, sel2, sel_in,clk);

  input [7:0] data_in;
  input ldA, ldB, sel1, sel2, sel_in, clk;
  output lt, gt, eq;
  wire [7:0] Aout, Bout, X, Y, Bus, Subout;

  Register regA(Aout, Bus, ldA, clk);
  Register regB(Bout, Bus, ldB, clk);
  Subtractor uSub(Subout, X, Y);
  Mux m1(X, Aout, Bout, sel1);
  Mux m2(Y, Aout, Bout, sel2);
  Mux m3(Bus, Subout, data_in, sel_in);
  compare Comp(lt, gt, eq, Aout, Bout);

endmodule


module Register(data_out, Bus, load, clk);
  input [7:0] Bus;
  input load, clk;
  output [7:0] data_out;
  reg [7:0] data_out;

  always @(posedge clk) begin
    if (load)
      data_out <= Bus;
  end
endmodule


module Subtractor(out, a, b);
  input [7:0] a, b;
  output reg [7:0] out;

  always @(*) begin
    out = a - b;
  end
endmodule


module Mux(out, in1, in2, sel);
  input [7:0] in1, in2;
  input sel;
  output [7:0] out;

  assign out = sel ? in2 : in1;
endmodule


module compare(lt, gt, eq, a, b);
  output lt, gt, eq;
  input [7:0] a, b;

  assign lt = (a < b);
  assign gt = (a > b);
  assign eq = (a == b);
endmodule
