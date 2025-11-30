module tb();

    reg  [7:0] data_in;
    reg        clk, start;

    wire       done;
    wire       ldA, ldB, sel1, sel2, sel_in;
    wire       lt, gt, eq;

    datapath Data(.ldA(ldA),.ldB(ldB),.clk(clk),.sel1(sel1),.sel2(sel2),.sel_in(sel_in),.data_in(data_in),.lt(lt),.gt(gt),.eq(eq));

    controller control(.ldA(ldA),.ldB(ldB),.sel1(sel1),.sel2(sel2),.sel_in(sel_in),.done(done),.data_in(data_in),.start(start),.lt(lt),.gt(gt),.eq(eq),.clk(clk));

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        start   = 1'b1;
        data_in = 8'd81;
        #10 data_in = 8'd51;  
        
    end
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb);
    end

    initial begin
        $monitor($time, "  A=%d  B=%d done=%b", Data.Aout,Data.Bout,done);
    end

    initial #100 $finish;
endmodule
