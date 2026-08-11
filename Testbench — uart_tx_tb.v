`timescale 1ns/1ps

module uart_tx_tb;

    reg clk;
    reg rst;
    reg tx_start;
    reg [7:0] tx_data;

    wire tx;
    wire busy;

    // Instantiate UART transmitter
    uart_tx #(
        .CLKS_PER_BIT(10)
    ) uut (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .busy(busy)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

    initial begin
        $dumpfile("uart_tx.vcd");
        $dumpvars(0, uart_tx_tb);

        clk      = 1'b0;
        rst      = 1'b1;
        tx_start = 1'b0;
        tx_data  = 8'b0;

        // Reset
        #20;
        rst = 1'b0;

        // Send 0xA5
        #20;
        tx_data  = 8'b10100101;
        tx_start = 1'b1;

        #10;
        tx_start = 1'b0;

        // Wait for transmission
        wait(busy == 1'b0);

        #50;

        // Send another byte
        tx_data  = 8'b01010101;
        tx_start = 1'b1;

        #10;
        tx_start = 1'b0;

        wait(busy == 1'b0);

        #50;

        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t | TX=%b | BUSY=%b | DATA=%b",
                 $time, tx, busy, tx_data);
    end

endmodule