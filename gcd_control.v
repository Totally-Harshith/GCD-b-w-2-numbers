module controller(ldA,ldB,sel1,sel2,sel_in,done,data_in,start,lt,gt,eq,clk);
    input lt,gt,eq,clk,start;
    input [7:0] data_in;
    output reg done,ldA,ldB,sel1,sel2,sel_in;

    reg [2:0] state,next_state;
    parameter S0 =3'b000,S1 =3'b001,S2 =3'b010,S3 =3'b011,S4 =3'b100,S5 =3'b101;

//did a mistake where i forgot to use begin/end for case statements and was too lazy to change so gave to chatgpt

    // state register

initial begin
    state = S0;
end

    always @(posedge clk) begin
        state <= next_state;
    end

    // next state + output logic
    always @(*) begin
        // defaults
        done = 0;ldA= 0;ldB= 0;sel1= 0;sel2=0;sel_in = 0;next_state = state;        
        case (state)
            S0: begin
                sel_in     = 1;
                ldA        = 1;
                next_state = S1;
            end
            S1: begin
                sel_in     = 1;
                ldB        = 1;
                next_state = S2;
            end
            S2: begin
                if (eq) begin
                    done      = 1;
                    next_state = S5;
                end else if (lt) begin
                    sel1      = 1; // X = Bout
                    sel2      = 0; // Y = Aout
                    sel_in    = 0; // Bus = Subout
                    ldB       = 1;
                    next_state = S3;
                end else if (gt) begin
                    sel1      = 0; // X = Aout
                    sel2      = 1; // Y = Bout
                    sel_in    = 0;
                    ldA       = 1;
                    next_state = S4;
                end
            end
            S3: begin
                if (eq) begin
                    done      = 1;
                    next_state = S5;
                end else if (lt) begin
                    sel1      = 1;
                    sel2      = 0;
                    sel_in    = 0;
                    ldB       = 1;
                    next_state = S3;
                end else if (gt) begin
                    sel1      = 0;
                    sel2      = 1;
                    sel_in    = 0;
                    ldA       = 1;
                    next_state = S4;
                end
            end
            S4: begin
                if (eq) begin
                    done      = 1;
                    next_state = S5;
                end else if (lt) begin
                    sel1      = 1;
                    sel2      = 0;
                    sel_in    = 0;
                    ldB       = 1;
                    next_state = S3;
                end else if (gt) begin
                    sel1      = 0;
                    sel2      = 1;
                    sel_in    = 0;
                    ldA       = 1;
                    next_state = S4;
                end
            end
            S5: begin
                done      = 1;
                ldA       = 0;
                ldB       = 0;
                next_state = S5;
            end
            default: begin
                done      = 0;
                ldA       = 0;
                ldB       = 0;
                next_state = S0;
            end
        endcase
    end
endmodule
