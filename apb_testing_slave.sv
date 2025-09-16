module apb_testing_slave(
    input  wire         PCLK,
    input  wire         PRESETn,
    input  wire         PSEL,
    input  wire [7:0]   PADDR,
    input  wire         PENABLE,
    input  wire         PWRITE,
    input  wire [31:0]  PWDATA,
    output reg [31:0]   PRDATA,
    output reg          PREADY,
    output wire         PSLVERR
    );

    // register bank
    reg [31:0] mem [0:15];  

    assign PSLVERR = 1'b0; 

    // APB protocol response
    always @(posedge PCLK or negedge PRESETn) begin
    if (!PRESETn) begin
        PREADY <= 1'b0;
        PRDATA <= '0;
    end else begin
        PREADY <= 1'b0;  // default ready = 0

        if (PSEL && !PENABLE) begin
            PREADY <= 1'b0;
        end else if (PSEL && PENABLE) begin
            PREADY <= 1'b1;
            if (PWRITE) begin
                mem[PADDR[5:2]] <= PWDATA;  // write into reg bank
            end else begin
                PRDATA <= mem[PADDR[5:2]];  // read from reg bank
            end
        end
    end
    end

endmodule : apb_testing_slave
