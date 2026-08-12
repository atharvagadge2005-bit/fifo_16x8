`timescale 1ns/1ps

module tb_fifo;

    reg clk;
    reg rst_n;
    reg wr_en;
    reg rd_en;
    reg [7:0] data_in;
    wire [7:0] data_out;
    wire full;
    wire empty;

    // Instantiate FIFO
    fifo_16x8 uut (
        .clk(clk),
        .rst_n(rst_n),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    // Clock (10 ns period)
    always #5 clk = ~clk;

    initial begin
        // Initial values
        clk = 0;
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        data_in = 8'h00;

        // ---------------- RESET ----------------
        #10;
        rst_n = 1;
        $display("Reset completed");

        //  WRITE 
        #10;
        wr_en = 1; data_in = 8'h11;   // Write 11

        #10;
        data_in = 8'h22;              // Write 22

        #10;
        data_in = 8'h33;              // Write 33

        #10;
        data_in = 8'h44;              // Write 44

        #10;
        wr_en = 0;

        // READ
        #10;
        rd_en = 1;                    // Read 11

        #10;
        $display("Read Data = %h", data_out);

        #10;
        $display("Read Data = %h", data_out);

        #10;
        $display("Read Data = %h", data_out);

        #10;
        $display("Read Data = %h", data_out);

        #10;
        rd_en = 0;

        // CHECK EMPTY FLAG 
        #10;
        if (empty)
            $display("FIFO is EMPTY");
        else
            $display("FIFO is NOT EMPTY");

        //  FILL FIFO 
        wr_en = 1;

        data_in = 8'h01; #10;
        data_in = 8'h02; #10;
        data_in = 8'h03; #10;
        data_in = 8'h04; #10;
        data_in = 8'h05; #10;
        data_in = 8'h06; #10;
        data_in = 8'h07; #10;
        data_in = 8'h08; #10;
        data_in = 8'h09; #10;
        data_in = 8'h0A; #10;
        data_in = 8'h0B; #10;
        data_in = 8'h0C; #10;
        data_in = 8'h0D; #10;
        data_in = 8'h0E; #10;
        data_in = 8'h0F; #10;
        data_in = 8'h10; #10;

        wr_en = 0;

        if (full)
            $display("FIFO is FULL");

      
        #10;
        wr_en = 1;
        data_in = 8'hFF;
        #10;
        wr_en = 0;

        // Finish
        #20;
        $finish;
    end

endmodule
