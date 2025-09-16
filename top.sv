module top;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import apb_pkg::*;
    
    apb_if apb();// instance of interface
    
    // Clock generation
    initial apb.PCLK = 0;
    always #5 apb.PCLK = ~apb.PCLK;

    initial begin
        apb.PRESETn = 0;
        repeat (10) @(posedge apb.PCLK);
        apb.PRESETn = 1;
    end

apb_testing_slave DUT(
    .PCLK   (apb.PCLK),
    .PRESETn(apb.PRESETn),
    .PSEL   (apb.PSEL),
    .PADDR  (apb.PADDR),
    .PENABLE(apb.PENABLE),
    .PWRITE (apb.PWRITE),
    .PWDATA (apb.PWDATA),
    .PRDATA (apb.PRDATA),
    .PREADY (apb.PREADY),
    .PSLVERR(apb.PSLVERR)
);
    
initial begin
    uvm_config_db#(virtual apb_if)::set(null, "*", "vif", apb);
    run_test("apb_test");
end
endmodule : top