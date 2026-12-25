`timescale 1ns/1ps

module tb_spi;

    // Waveform generation
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_spi);
    end

    // Input signals
    reg clk = 0;
    reg rst = 1;
    reg start = 0;
    reg miso = 0;

    reg [7:0] tx_data = 0;
    reg [7:0] received = 0;

    // Output signals
    wire [7:0] rx_data;
    wire sck, cs_n, mosi, done;

    // Verification counters
    integer edges = 0;
    integer errors = 0;

    time t0;

    // Device under test
    spi_master dut(
        clk, rst, start,
        tx_data, miso,
        mosi, sck, cs_n,
        done, rx_data
    );

    // 50 MHz clock generator
    always #10 clk = ~clk;

    // Slave receives MOSI data
    always @(posedge sck)
        if (!cs_n) begin

            received = {received[6:0], mosi};

            edges = edges + 1;

            // Clock timing verification
            if ($time-t0 != 100+200*(edges-1))
                errors = errors + 1;

        end

    // Automatic SPI transfer
    task transfer;

        input [7:0] send_byte;
        input [7:0] reply;

        integer i;

        begin

            @(negedge clk);

            tx_data = send_byte;
            start = 1;
            miso = reply[7];
            edges = 0;

            @(negedge cs_n);

            t0 = $time;

            @(negedge clk);

            start = 0;

            // Slave sends data
            for (i=6; i>=0; i=i-1) begin

                @(negedge sck);

                miso = reply[i];

            end

            @(posedge done);

            #1;

            // Verification of received data
            if (received !== send_byte ||
                rx_data !== reply ||
                edges != 8 ||
                cs_n !== 1 ||
                sck !== 0 ||
                $time-t0 != 1601)

                errors = errors + 1;

            $display("MOSI=%h MISO=%h RX=%h edges=%d errors=%d",
                     received, reply, rx_data, edges, errors);

            @(negedge clk);

        end

    endtask

    initial begin

        // Reset
        repeat(3) @(negedge clk);

        rst = 0;

        // Test cases
        transfer(8'hA5, 8'h3C);
        transfer(8'h00, 8'hFF);
        transfer(8'hFF, 8'h00);
        transfer(8'h96, 8'h69);

        #40;

        if (errors == 0)
            $display("ALL TESTS PASSED");

        else
            $display("FAIL");

        $finish;

    end

    // Simulation timeout
    initial begin

        #10000;

        $display("FAIL: timeout");

        $finish;

    end

endmodule