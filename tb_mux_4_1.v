`timescale 1ns / 1ps

module tb_mux_4_1;

    reg  [3:0] data_in;
    reg  [1:0] sel;
    wire       y;

    integer errors = 0;

    // Instantiate the Unit Under Test (UUT)
    mux_4_1 uut (
        .data_in(data_in),
        .sel(sel),
        .y(y)
    );

    // Reference model for self-checking
    function exp_y;
        input [3:0] d;
        input [1:0] s;
        begin
            exp_y = d[s];   // bit-select works cleanly for a 4:1 mux
        end
    endfunction

    // Waveform generation (VCD only)
    initial begin
        $dumpfile("mux_4_1_dump.vcd");
        $dumpvars(0, tb_mux_4_1);
    end

    // Cleaner time display
    initial $timeformat(-9, 0, " ns", 6);

    // Task to apply a vector and self-check
    task apply_and_check;
        input [3:0] d;
        input [1:0] s;
        begin
            data_in = d;
            sel     = s;
            #10;
            if (y !== exp_y(d, s)) begin
                $display("FAIL @ %0t: data_in=%b sel=%b y=%b expected=%b",
                          $time, data_in, sel, y, exp_y(d, s));
                errors = errors + 1;
            end
        end
    endtask

    integer i, j;

    initial begin
        $display("Time\t\t data_in  sel | y");
        $monitor("%0t\t %b     %b   | %b", $time, data_in, sel, y);

        // Directed tests (your original cases, now checked)
        apply_and_check(4'b1010, 2'b00);
        apply_and_check(4'b1010, 2'b01);
        apply_and_check(4'b1010, 2'b10);
        apply_and_check(4'b1010, 2'b11);
        apply_and_check(4'b0101, 2'b00);

        // Exhaustive sweep: all 16 data patterns x 4 select lines
        for (i = 0; i < 16; i = i + 1)
            for (j = 0; j < 4; j = j + 1)
                apply_and_check(i[3:0], j[1:0]);

        if (errors == 0)
            $display("*** ALL TESTS PASSED ***");
        else
            $display("*** TESTBENCH FAILED: %0d error(s) ***", errors);

        $finish;
    end

endmodule


