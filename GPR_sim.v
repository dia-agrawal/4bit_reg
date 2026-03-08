// GPR_sim.v
module GPR_sim();

    reg  [3:0] D;
    reg  [1:0] S;
    reg        L_in, R_in, CLK = 0, CLR;
    wire [3:0] Q;

    GPR dut(Q, S, D, CLR, CLK, L_in, R_in);

    // Create simulation clock
    initial forever #5 CLK = ~CLK;

    initial begin
        S    = 0;
        D    = 4'b1100;   // Clear (D value set up)
        CLR  = 0;
        L_in = 0;
        R_in = 0;         // Clear inputs

        #10 S   = 3;
            CLR = 1;      // Parallel Load

        #10 S   = 1;      // Shift Right
        #10 S   = 2;      // Shift Left

        #10 S   = 1;
            L_in = 1;     // Shift Right inserting '1'

        #10 S   = 2;
            R_in = 1;     // Shift Left inserting '1'
    end

endmodule