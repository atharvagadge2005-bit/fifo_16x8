module fifo_16x8(
    input clk,
    input rst_n,
    input wr_en,
    input rd_en,
    input [7:0] data_in,
    output reg [7:0] data_out,
    output wire full,
    output wire empty
);

    // FIFO memory
    reg [7:0] memory [0:15];

    // Write pointer and read pointer
    reg [3:0] wr_ptr;
    reg [3:0] rd_ptr;

    // Counter to store number of data present in FIFO
    reg [4:0] fifo_cnt;

    // FIFO status
    assign empty = (fifo_cnt == 0);
    assign full  = (fifo_cnt == 16);

    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n)
        begin
            wr_ptr   <= 0;
            rd_ptr   <= 0;
            fifo_cnt <= 0;
            data_out <= 0;
        end
        else
        begin

            // Write data into FIFO
            if (wr_en && !full)
            begin
                memory[wr_ptr] <= data_in;
                wr_ptr <= wr_ptr + 1;
            end

            // Read data from FIFO
            if (rd_en && !empty)
            begin
                data_out <= memory[rd_ptr];
                rd_ptr <= rd_ptr + 1;
            end

            // Update FIFO counter
            if (wr_en && !full && !(rd_en && !empty))
            begin
                fifo_cnt <= fifo_cnt + 1;
            end
            else if (rd_en && !empty && !(wr_en && !full))
            begin
                fifo_cnt <= fifo_cnt - 1;
            end
        end
    end

endmodule
