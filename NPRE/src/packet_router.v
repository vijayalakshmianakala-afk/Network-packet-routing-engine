`timescale 1ns/1ps

module packet_router (
    input  wire        clk,
    input  wire        reset,

    input  wire        packet_valid,
    input  wire [31:0] packet_data,

    output reg [31:0] port0_data,
    output reg [31:0] port1_data,
    output reg [31:0] port2_data,
    output reg [31:0] port3_data,

    output reg        port0_valid,
    output reg        port1_valid,
    output reg        port2_valid,
    output reg        port3_valid,

    output reg        packet_drop
);

    // Destination address
    reg [7:0] destination;

    always @(posedge clk) begin

        if (reset) begin

            port0_data <= 32'b0;
            port1_data <= 32'b0;
            port2_data <= 32'b0;
            port3_data <= 32'b0;

            port0_valid <= 1'b0;
            port1_valid <= 1'b0;
            port2_valid <= 1'b0;
            port3_valid <= 1'b0;

            packet_drop <= 1'b0;

        end

        else begin

            // Default values
            port0_valid <= 1'b0;
            port1_valid <= 1'b0;
            port2_valid <= 1'b0;
            port3_valid <= 1'b0;

            packet_drop <= 1'b0;

            if (packet_valid) begin

                // Extract destination
                destination = packet_data[31:24];

                case (destination)

                    // -----------------------------
                    // Port 0
                    // -----------------------------

                    8'h10: begin

                        port0_data <= packet_data;
                        port0_valid <= 1'b1;

                    end

                    // -----------------------------
                    // Port 1
                    // -----------------------------

                    8'h20: begin

                        port1_data <= packet_data;
                        port1_valid <= 1'b1;

                    end

                    // -----------------------------
                    // Port 2
                    // -----------------------------

                    8'h30: begin

                        port2_data <= packet_data;
                        port2_valid <= 1'b1;

                    end

                    // -----------------------------
                    // Port 3
                    // -----------------------------

                    8'h40: begin

                        port3_data <= packet_data;
                        port3_valid <= 1'b1;

                    end

                    // -----------------------------
                    // Unknown destination
                    // -----------------------------

                    default: begin

                        packet_drop <= 1'b1;

                    end

                endcase

            end

        end

    end

endmodule