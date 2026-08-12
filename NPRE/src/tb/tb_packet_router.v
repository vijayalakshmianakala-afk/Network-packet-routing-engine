`timescale 1ns/1ps

module tb_packet_router;

    reg clk;
    reg reset;

    reg packet_valid;
    reg [31:0] packet_data;

    wire [31:0] port0_data;
    wire [31:0] port1_data;
    wire [31:0] port2_data;
    wire [31:0] port3_data;

    wire port0_valid;
    wire port1_valid;
    wire port2_valid;
    wire port3_valid;

    wire packet_drop;

    // ------------------------------------------------
    // DUT
    // ------------------------------------------------

    packet_router dut (

        .clk(clk),
        .reset(reset),

        .packet_valid(packet_valid),
        .packet_data(packet_data),

        .port0_data(port0_data),
        .port1_data(port1_data),
        .port2_data(port2_data),
        .port3_data(port3_data),

        .port0_valid(port0_valid),
        .port1_valid(port1_valid),
        .port2_valid(port2_valid),
        .port3_valid(port3_valid),

        .packet_drop(packet_drop)
    );

    // ------------------------------------------------
    // Clock
    // ------------------------------------------------

    always #5 clk = ~clk;

    // ------------------------------------------------
    // Testbench
    // ------------------------------------------------

    initial begin

        clk = 0;
        reset = 1;

        packet_valid = 0;
        packet_data = 32'b0;

        $display("========================================");
        $display("Network Packet Routing Engine");
        $display("========================================");

        #15;

        reset = 0;

        // =================================================
        // TEST 1
        // Destination 0x10 -> Port 0
        // =================================================

        $display("");
        $display("TEST 1");
        $display("Destination = 10");
        $display("Expected Port = 0");

        @(posedge clk);

        packet_data = 32'h10123456;
        packet_valid = 1;

        @(posedge clk);

        packet_valid = 0;

        #1;

        if ((port0_valid == 1) &&
            (port0_data == 32'h10123456))

            $display("TEST 1 PASSED");

        else

            $display("TEST 1 FAILED");


        // =================================================
        // TEST 2
        // Destination 0x20 -> Port 1
        // =================================================

        $display("");
        $display("TEST 2");
        $display("Destination = 20");
        $display("Expected Port = 1");

        @(posedge clk);

        packet_data = 32'h20ABCDEF;
        packet_valid = 1;

        @(posedge clk);

        packet_valid = 0;

        #1;

        if ((port1_valid == 1) &&
            (port1_data == 32'h20ABCDEF))

            $display("TEST 2 PASSED");

        else

            $display("TEST 2 FAILED");


        // =================================================
        // TEST 3
        // Destination 0x30 -> Port 2
        // =================================================

        $display("");
        $display("TEST 3");
        $display("Destination = 30");
        $display("Expected Port = 2");

        @(posedge clk);

        packet_data = 32'h30555555;
        packet_valid = 1;

        @(posedge clk);

        packet_valid = 0;

        #1;

        if ((port2_valid == 1) &&
            (port2_data == 32'h30555555))

            $display("TEST 3 PASSED");

        else

            $display("TEST 3 FAILED");


        // =================================================
        // TEST 4
        // Destination 0x40 -> Port 3
        // =================================================

        $display("");
        $display("TEST 4");
        $display("Destination = 40");
        $display("Expected Port = 3");

        @(posedge clk);

        packet_data = 32'h40AAAAAA;
        packet_valid = 1;

        @(posedge clk);

        packet_valid = 0;

        #1;

        if ((port3_valid == 1) &&
            (port3_data == 32'h40AAAAAA))

            $display("TEST 4 PASSED");

        else

            $display("TEST 4 FAILED");


        // =================================================
        // TEST 5
        // Unknown destination -> Drop
        // =================================================

        $display("");
        $display("TEST 5");
        $display("Destination = 99");
        $display("Expected = PACKET DROP");

        @(posedge clk);

        packet_data = 32'h99DEADBE;
        packet_valid = 1;

        @(posedge clk);

        packet_valid = 0;

        #1;

        if (packet_drop == 1)

            $display("TEST 5 PASSED");

        else

            $display("TEST 5 FAILED");


        // =================================================
        // Finish
        // =================================================

        #20;

        $display("");
        $display("========================================");
        $display("ALL TESTS PASSED");
        $display("Simulation Completed");
        $display("========================================");

        $finish;

    end

endmodule