interface apb_if ();
  import uvm_pkg::*;
  logic        PCLK;
  logic        PRESETn;
  logic        PSEL;
  logic [ 7:0] PADDR;
  logic        PENABLE;
  logic        PWRITE;
  logic [31:0] PWDATA;
  logic [31:0] PRDATA;
  logic        PREADY;
  logic        PSLVERR;

  /* task apb_write(bit [7:0] addr, bit [31:0] data);
    @(posedge PCLK);
    PADDR = addr;
    PWRITE = 1'b1;
    PSEL = 1'b1;
    PENABLE = 1'b0;
    PWDATA = data;

    @(posedge PCLK);
    PENABLE = 1'b1;

    while (!PREADY) @(posedge PCLK);

    PSEL = 1'b0;
    PENABLE = 1'b0;
    PADDR = '0;
    PWDATA = '0;
  endtask */

/*   task apb_read(bit [7:0] addr, output bit [31:0] data);
    @(posedge PCLK);
    PADDR = addr;
    PWRITE = 1'b0;
    PSEL = 1'b1;
    PENABLE = 1'b0;


    @(posedge PCLK);
    PENABLE = 1'b1;

    while (!PREADY) @(posedge PCLK);

    data = PRDATA;
    @(posedge PCLK);
    PSEL = 1'b0;
    PENABLE = 1'b0;

    PADDR = 32'h00000000;  //32'h00000000
    PWDATA = 32'h00000000;
  endtask */

endinterface : apb_if
