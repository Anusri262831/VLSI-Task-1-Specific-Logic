
`timescale 1ns / 1ps

module testbench;

reg reset;
reg enable;
reg a;
reg b;

wire y;

integer i;
integer errors;
reg expected;

// Design Under Test
controller dut (
    .reset(reset),
    .enable(enable),
    .a(a),
    .b(b),
    .y(y)
);

initial begin

    errors = 0;

    $display("===== TRUTH TABLE VERIFICATION =====");

    // Test all 16 input combinations
    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, a, b} = i;

        expected = (~reset) & enable & a & b;

        #10;

        if (y === expected)
            $display("PASS Test %0d: R=%b E=%b A=%b B=%b Y=%b",
                     i+1, reset, enable, a, b, y);
        else begin
            $display("FAIL Test %0d", i+1);
            errors = errors + 1;
        end

    end

    $display("===== VALIDATION TESTS =====");

    // T01 - Normal Input
    reset = 0;
    enable = 1;
    a = 1;
    b = 1;

    expected = 1;
    #10;

    if (y === expected)
        $display("T01 PASS: Normal Input, Y=%b", y);
    else begin
        $display("T01 FAIL");
        errors = errors + 1;
    end

    // T02 - Missing or Unknown Input
    reset = 0;
    enable = 1;
    a = 1;
    b = 1'bx;

    expected = 1'bx;
    #10;

    if (y === expected)
        $display("T02 PASS: Missing Input, Y=%b", y);
    else begin
        $display("T02 FAIL");
        errors = errors + 1;
    end

    // T03 - Constraint Violation
    reset = 0;
    enable = 1;
    a = 1;
    b = 1'bz;

    expected = 1'bx;
    #10;

    if (y === expected)
        $display("T03 PASS: Constraint Violation, Y=%b", y);
    else begin
        $display("T03 FAIL");
        errors = errors + 1;
    end

    $display("==============================");
    $display("Total truth table tests = 16");
    $display("Total validation tests = 3");
    $display("Total failed tests = %0d", errors);

    $finish;

end

endmodule
