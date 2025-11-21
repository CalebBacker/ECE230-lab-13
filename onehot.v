module onehot(
    input  w,
    input  clk,
    input  reset,
    output z,
    output Astate,
    output Bstate,
    output Cstate,
    output Dstate,
    output Estate
);
    // Next-state signals
    wire Anext, Bnext, Cnext, Dnext, Enext;

    // State flip-flops (one-hot)
    dff A_ff (
        .Default(1'b1),      // start in A
        .D(Anext),
        .clk(clk),
        .reset(reset),
        .Q(Astate)
    );

    dff B_ff (
        .Default(1'b0),
        .D(Bnext),
        .clk(clk),
        .reset(reset),
        .Q(Bstate)
    );

    dff C_ff (
        .Default(1'b0),
        .D(Cnext),
        .clk(clk),
        .reset(reset),
        .Q(Cstate)
    );

    dff D_ff (
        .Default(1'b0),
        .D(Dnext),
        .clk(clk),
        .reset(reset),
        .Q(Dstate)
    );

    dff E_ff (
        .Default(1'b0),
        .D(Enext),
        .clk(clk),
        .reset(reset),
        .Q(Estate)
    );

    // z = 1 in states C or E
    assign z = Cstate | Estate;

    // One-hot next-state logic:

    // A has no transitions back into it
    assign Anext = 1'b0;

    // Next=B when A, D, or E and w=0
    assign Bnext = (~w) & (Astate | Dstate | Estate);

    // Next=C when B or C and w=0
    assign Cnext = (~w) & (Bstate | Cstate);

    // Next=D when A, B, or C and w=1
    assign Dnext = w & (Astate | Bstate | Cstate);

    // Next=E when D or E and w=1
    assign Enext = w & (Dstate | Estate);

endmodule
