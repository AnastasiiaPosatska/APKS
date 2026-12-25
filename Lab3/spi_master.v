`timescale 1ns/1ps

// SPI Transmitter
// Sends data from MSB to LSB

module spi_tx(
    input clk,
    input rst,
    input load,
    input shift,
    input [7:0] data,
    output mosi
);

    // Transmission shift register
    reg [7:0] q;

    assign mosi = q[7];

    always @(posedge clk)
        if (rst)
            q <= 0;
        else if (load)
            q <= data;
        else if (shift)
            q <= {q[6:0], 1'b0};

endmodule


// SPI Receiver
// Samples incoming data on rising SCK edges

module spi_rx(
    input clk,
    input rst,
    input sample,
    input miso,
    output reg [7:0] data
);

    // Receive shift register
    always @(posedge clk)
        if (rst)
            data <= 0;
        else if (sample)
            data <= {data[6:0], miso};

endmodule


// SPI Master
// Mode 0: CPOL = 0, CPHA = 0
// System clock: 50 MHz
// SPI clock: 5 MHz

module spi_master(
    input clk,                // System clock
    input rst,                // Reset
    input start,              // Start transmission
    input [7:0] tx_data,      // Input byte
    input miso,               // Slave output

    output mosi,              // Master output
    output reg sck,           // SPI clock
    output reg cs_n,          // Chip select
    output reg done,          // Transfer complete
    output [7:0] rx_data      // Received byte
);

    // Clock divider
    reg [2:0] div;

    // Bit counter
    reg [2:0] bit_no;

    // Load data when idle
    wire load = cs_n && start;

    // Five clock cycles per half-period
    wire tick = !cs_n && (div == 4);

    // Transmitter
    spi_tx tx(
        clk, rst, load,
        tick && sck,
        tx_data, mosi
    );

    // Receiver
    spi_rx rx(
        clk, rst,
        tick && !sck,
        miso, rx_data
    );

    always @(posedge clk) begin

        // Reset state
        if (rst) begin
            cs_n <= 1;
            sck <= 0;
            done <= 0;
            div <= 0;
            bit_no <= 0;
        end

        else begin

            done <= 0;

            // Start transmission
            if (load) begin
                cs_n <= 0;
                div <= 0;
                bit_no <= 0;
            end

            // Data transmission
            else if (!cs_n) begin

                if (!tick)
                    div <= div + 1'b1;

                else begin

                    div <= 0;
                    sck <= !sck;

                    // Falling edge
                    if (sck) begin

                        if (bit_no == 7) begin
                            cs_n <= 1;
                            done <= 1;
                        end

                        else
                            bit_no <= bit_no + 1'b1;

                    end
                end
            end
        end
    end

endmodule