

module tb_decoder;

    // DUT signals
    reg        en;
    reg  [2:0] a;
    wire [7:0] y;

    integer errors = 0;
    integer i;

    // Instantiate DUT
    decoder dut (
        .en (en),
        .a  (a),
        .y  (y)
    );

    // Task to check output against expected value
    task check_output;
        input [7:0] expected;
        begin
            #1; // small delay to let combinational logic settle
            if (y !== expected) begin
                $display("[%0t] ERROR: en=%b a=%b -> y=%b (expected %b)",
                          $time, en, a, y, expected);
                errors = errors + 1;
            end
            else begin
                $display("[%0t] PASS : en=%b a=%b -> y=%b",
                          $time, en, a, y);
            end
        end
    endtask

    initial begin
        // ---- Waveform dump in VCD format ----
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_decoder);

        $display("=== Starting 3:8 Behavioral Decoder Testbench ===");

        // ---- Test 1: Enable = 0, output should always be 0000_0000 ----
        en = 0;
        for (i = 0; i < 8; i = i + 1) begin
            a = i[2:0];
            #10;
            check_output(8'b0000_0000);
        end

        // ---- Test 2: Enable = 1, sweep through all select values ----
        en = 1;
        for (i = 0; i < 8; i = i + 1) begin
            a = i[2:0];
            #10;
            check_output(8'b0000_0001 << i);
        end

        // ---- Test 3: Toggle enable mid-select ----
        a = 3'b101;
        en = 1; #10; check_output(8'b0010_0000);
        en = 0; #10; check_output(8'b0000_0000);
        en = 1; #10; check_output(8'b0010_0000);

        // ---- Summary ----
        #10;
        if (errors == 0)
            $display("=== ALL TESTS PASSED ===");
        else
            $display("=== TESTBENCH FAILED: %0d error(s) ===", errors);

        $finish;
    end

endmodule




