`timescale 1ns/1ns
// Self-checking testbench. Run from the folder that holds the CSV files.
module tb_controller;
    reg clk = 0, reset = 1, enable = 0, a = 0, b = 0;
    wire out;
    integer errors = 0, applied = 0, rejected = 0;

    controller dut (.clk(clk), .reset(reset), .enable(enable),
                    .input_a(a), .input_b(b), .out(out));
    always #5 clk = ~clk;

    task check(input expected, input [8*40:1] name);
        begin
            if (out !== expected) errors = errors + 1;
            $display("%0s: reset=%b enable=%b a=%b b=%b expected=%b observed=%b %0s",
                name, reset, enable, a, b, expected, out,
                out === expected ? "PASS" : "FAIL");
        end
    endtask

    // Rows with missing or non-binary values are rejected, never driven into the design.
    task run_file(input [8*40:1] fname);
        reg [8*100:1] line;
        reg [8*3:1] id;
        integer fd, n, len, r, e, x, y, z;
        begin
            fd = $fopen(fname, "r");
            if (fd == 0) begin
                $display("Cannot open %0s", fname); errors = errors + 1;
            end else begin
                $display("--- %0s", fname);
                len = $fgets(line, fd);
                while (len > 0) begin
                    id = 0;
                    n = $sscanf(line, "%3s,%d,%d,%d,%d,%d", id, r, e, x, y, z);
                    if (line[8*len -: 8] != "#" && id != "cas") begin
                        if (n != 6) begin
                            rejected = rejected + 1;
                            $display("%0s: REJECTED, missing or unreadable value", id);
                        end else if ((r != 0 && r != 1) || (e != 0 && e != 1) ||
                                     (x != 0 && x != 1) || (y != 0 && y != 1) ||
                                     (z != 0 && z != 1)) begin
                            rejected = rejected + 1;
                            $display("%0s: REJECTED, value is not 0 or 1", id);
                        end else begin
                            @(negedge clk);
                            reset = r; enable = e; a = x; b = y;
                            @(posedge clk); #1;
                            applied = applied + 1;
                            check(z[0], id);
                        end
                    end
                    len = $fgets(line, fd);
                end
                $fclose(fd);
            end
        end
    endtask

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_controller);
        run_file("practice-data.csv");
        run_file("synthetic-missing.csv");
        run_file("synthetic-invalid.csv");

        $display("--- synchronous reset check");
        @(negedge clk); reset = 0; enable = 1; a = 1; b = 1;
        @(posedge clk); #1; check(1'b1, "R1 set output");
        @(negedge clk); reset = 1; #1; check(1'b1, "R2 reset before edge");
        @(posedge clk); #1; check(1'b0, "R3 reset after edge");

        $display("Applied=%0d Rejected=%0d Errors=%0d", applied, rejected, errors);
        $finish;
    end
endmodule
