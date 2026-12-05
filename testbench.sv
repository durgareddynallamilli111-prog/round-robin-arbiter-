module tb;
    logic clk;
    logic rst;
    logic [3:0] req;
    logic [3:0] grant;
    round_robin_arbiter dut (
        .clk(clk),
        .rst(rst),
        .req(req),
        .grant(grant)
    );
    initial clk = 0;
    always #5 clk = ~clk;
    task check_grant(
        input logic [3:0] request,
        input logic [3:0] expected
    );
    begin
        @(negedge clk);
        req = request;
        #1;
        if (grant !== expected) begin
            $display("FAIL: req=%b grant=%b expected=%b",
                     req, grant, expected);
            $fatal;
        end
        else begin
            $display("PASS: req=%b grant=%b",
                     req, grant);
        end
        @(posedge clk);
        #1;
    end
    endtask
    initial begin
        rst = 1;
        req = 0;

        repeat (2) @(posedge clk);
        #1 rst = 0;
        check_grant(4'b1111, 4'b0001);
        check_grant(4'b1111, 4'b0010);
        check_grant(4'b1111, 4'b0100);
        check_grant(4'b1111, 4'b1000);
        check_grant(4'b1111, 4'b0001);
        check_grant(4'b0100, 4'b0100);
        check_grant(4'b0000, 4'b0000);
        $display("ALL TESTS PASSED");
        $finish;
    end
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
    end
endmodule

