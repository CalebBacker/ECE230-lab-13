module top(
    input [0:0] sw,
    output [9:0] led,
    input btnC, // clk
    input btnU // reset
);

// Local wires
    wire w      = sw[0];
    wire clk    = btnC;
    wire reset  = btnU;

    // One-hot FSM signals
    wire z_onehot;
    wire Astate, Bstate, Cstate, Dstate, Estate;

    // Binary FSM signals
    wire z_binary;
    wire [2:0] bin_state;

 
    onehot onehot_inst (
        .w(w),
        .clk(clk),
        .reset(reset),
        .z(z_onehot),
        .Astate(Astate),
        .Bstate(Bstate),
        .Cstate(Cstate),
        .Dstate(Dstate),
        .Estate(Estate)
    );

    binary binary_inst (
        .w(w),
        .clk(clk),
        .reset(reset),
        .z(z_binary),
        .state(bin_state)
    );

    assign led[0]   = z_onehot;    // One-hot output z
    assign led[1]   = z_binary;    // Binary output z

    assign led[2]   = Astate;      // One-hot state A
    assign led[3]   = Bstate;      // One-hot state B
    assign led[4]   = Cstate;      // One-hot state C
    assign led[5]   = Dstate;      // One-hot state D
    assign led[6]   = Estate;      // One-hot state E

    assign led[9:7] = bin_state;   // Binary encoded state

endmodule