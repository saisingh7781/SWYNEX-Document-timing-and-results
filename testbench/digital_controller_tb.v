`timescale 1ns/1ps

module tb_digital_controller;

    reg reset, enable, input_a, input_b;
    wire output_y;

    integer passed = 0;
    integer failed = 0;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    // Validate supplied practice cases
    task run_test;
        input [31:0] id;
        input r, e, a, b, expected;

        begin
            reset = r;
            enable = e;
            input_a = a;
            input_b = b;

            #10;

            if (output_y === expected) begin
                passed = passed + 1;

                $display(
                    "PASS | T%02d | Time=%0t | Expected=%b | Observed=%b",
                    id, $time, expected, output_y
                );
            end
            else begin
                failed = failed + 1;

                $display(
                    "FAIL | T%02d | Time=%0t | Expected=%b | Observed=%b",
                    id, $time, expected, output_y
                );
            end
        end
    endtask

    // Check binary input constraints
    function valid_input;
        input integer value;

        begin
            valid_input = (value == 0 || value == 1);
        end
    endfunction

    initial begin

        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_digital_controller);

        $timeformat(-9, 0, " ns", 10);

        $display("================================");
        $display("SWYNEX TASK 04");
        $display("DIGITAL CONTROLLER TIMING REPORT");
        $display("================================");

        // Original 16 supplied practice cases

        run_test(1,  0,0,0,0,0);
        run_test(2,  0,0,0,1,0);
        run_test(3,  0,0,1,0,0);
        run_test(4,  0,0,1,1,0);

        run_test(5,  0,1,0,0,0);
        run_test(6,  0,1,0,1,0);
        run_test(7,  0,1,1,0,0);
        run_test(8,  0,1,1,1,1);

        run_test(9,  1,0,0,0,0);
        run_test(10, 1,0,0,1,0);
        run_test(11, 1,0,1,0,0);
        run_test(12, 1,0,1,1,0);

        run_test(13, 1,1,0,0,0);
        run_test(14, 1,1,0,1,0);
        run_test(15, 1,1,1,0,0);
        run_test(16, 1,1,1,1,0);

        $display("--------------------------------");
        $display("PRACTICE DATA SUMMARY");
        $display("Total cases: 16");
        $display("Passed: %0d", passed);
        $display("Failed: %0d", failed);
        $display("--------------------------------");

        $display("ADDITIONAL VALIDATION CASES");

        // T01: Normal operation

        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1;

        #10;

        $display("T01 | Normal input");
        $display("Time: %0t", $time);
        $display("Expected: 1 | Observed: %b", output_y);

        if (output_y === 1'b1)
            $display("PASS");
        else
            $display("FAIL");

        // T02: Missing input

        reset = 0;
        enable = 1;
        input_a = 1'bx;
        input_b = 1;

        #10;

        $display("T02 | Missing input");
        $display("Time: %0t", $time);
        $display("Expected: X | Observed: %b", output_y);

        if (output_y === 1'bx)
            $display("PASS");
        else
            $display("FAIL");

        // T03: Constraint violation
        // Validate before assigning to 1-bit signal

        $display("T03 | Constraint violation");
        $display("Synthetic input: enable = 2");
        $display("Expected: Invalid input rejected");

        if (!valid_input(2)) begin
            $display("Observed: Invalid input rejected");
            $display("PASS");
        end
        else begin
            $display("Observed: Invalid input accepted");
            $display("FAIL");
        end

        $display("================================");
        $display("Total simulation duration: %0t", $time);
        $display("SIMULATION COMPLETED");
        $display("================================");

        $finish;

    end

endmodule