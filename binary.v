module binary(
    input        w,
    input        clk,
    input        reset,
    output       z,
    output [2:0] state 
);
    // Next-state signals
    reg [2:0] Next;

    // 3 flip-flops for the binary state
    dff bit0 (
        .Default(1'b0),
        .D(Next[0]),
        .clk(clk),
        .reset(reset),
        .Q(state[0])
    );

    dff bit1 (
        .Default(1'b0),
        .D(Next[1]),
        .clk(clk),
        .reset(reset),
        .Q(state[1])
    );

    dff bit2 (
        .Default(1'b0),
        .D(Next[2]),
        .clk(clk),
        .reset(reset),
        .Q(state[2])
    );

    //z = 1 only in states C (010) or E (100)
    assign z = (state == 3'b010) | (state == 3'b100);

    // Next-state logic
    always @(*) begin
        case (state)
            3'b000: begin // A
                if (!w) Next = 3'b001; // B
                else    Next = 3'b011; // D
            end

            3'b001: begin // B
                if (!w) Next = 3'b010; // C
                else    Next = 3'b011; // D
            end

            3'b010: begin // C
                if (!w) Next = 3'b010; // C
                else    Next = 3'b011; // D
            end

            3'b011: begin // D
                if (!w) Next = 3'b001; // B
                else    Next = 3'b100; // E
            end

            3'b100: begin // E
                if (!w) Next = 3'b001; // B
                else    Next = 3'b100; // E
            end

            // Any invalid state gets reset back to A
            default: begin
                Next = 3'b000; // A
            end
        endcase
    end

endmodule
