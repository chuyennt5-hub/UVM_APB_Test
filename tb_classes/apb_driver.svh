
class apb_driver extends uvm_driver#(apb_seq_item);
    `uvm_component_utils(apb_driver)    

    // Virtual interface
    virtual apb_if vif;

    // Constructor
    function new(string name, uvm_component parent );
        super.new(name, parent);
    endfunction

    // Build phase to connect the virtual interface
     function void build_phase(uvm_phase phase);
     
        if (!uvm_config_db#(virtual apb_if)::get(this, "", "vif", vif)) 
            `uvm_fatal("APB_DRIVER", "Virtual interface not set for apb_driver")
        
    endfunction

    // Main run phase
     task run_phase(uvm_phase phase);
        apb_seq_item req;

        forever begin
            // Get the next transaction from the sequencer
            seq_item_port.get_next_item(req);
            `uvm_info(get_type_name(), $sformatf("Driving transaction: ADDR=0x%0h, DATA=0x%0h, WRITE=%0b", req.addr, req.data, req.write), UVM_MEDIUM)

            // Drive the transaction on the APB interface
            if (req.write) 
                apb_write(req.addr, req.data);
             else 
                apb_read(req.addr, req.rdata);
                // Store read data back to the sequence item
                seq_item_port.item_done();
                        
            end
    endtask

    // APB write task: move từ apb_if sang apb_driver
     task apb_write(bit [7:0] addr, bit [31:0] data);
        @(posedge vif.PCLK);
        vif.PADDR <= addr;
        vif.PWRITE <= 1'b1;
        vif.PSEL <= 1'b1;
        vif.PENABLE <= 1'b0;
        vif.PWDATA <= data;

        @(posedge vif.PCLK);
        vif.PENABLE <= 1'b1;

        // Cho den PREADY = 1
       while (!vif.PREADY) 
        @(posedge vif.PCLK); // Neu PREADY = 0, cho den canh len PCLK thi moi xet PREADY
        
        vif.PSEL <= 1'b0;
        vif.PENABLE <= 1'b0;
        vif.PADDR <= '0;
        vif.PWDATA <= '0;
        vif.PWRITE <= 1'b0;
    endtask
    // APB read task
     task apb_read(bit [7:0] addr, output bit [31:0] data);
        @(posedge vif.PCLK);
        vif.PADDR <= addr;
        vif.PWRITE <= 1'b0;
        vif.PSEL <= 1'b1;
        vif.PENABLE <= 1'b0;

        @(posedge vif.PCLK);
        vif.PENABLE <= 1'b1;

        while (!vif.PREADY) @(posedge vif.PCLK);

        data = vif.PRDATA;

        vif.PSEL <= 1'b0;
        vif.PENABLE <= 1'b0;
        vif.PADDR <= '0;
        vif.PRDATA <= '0;
    endtask
    

endclass : apb_driver

