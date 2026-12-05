module round_robin_arbiter (
    input  logic       clk,
    input  logic       rst,
    input  logic [3:0] req,
    output logic [3:0] grant
);

    logic [1:0] priority_ptr;
    integer k;
    integer idx;
    logic found;
    always_comb begin
        grant = 4'b0000;
        found = 1'b0;
        for (k = 0; k < 4; k = k + 1) begin
            idx = priority_ptr + k;
            if (idx >= 4)
                idx = idx - 4;
            if (!found && req[idx]) begin
                grant[idx] = 1'b1;
                found = 1'b1;
            end
        end
    end
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            priority_ptr <= 2'd0;
        end
        else begin
            if (grant[0])
                priority_ptr <= 2'd1;
            else if (grant[1])
                priority_ptr <= 2'd2;
            else if (grant[2])
                priority_ptr <= 2'd3;
            else if (grant[3])
                priority_ptr <= 2'd0;
        end
    end
endmodule
