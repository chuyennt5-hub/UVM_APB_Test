// File: apb_monitor.svh

class apb_monitor extends uvm_monitor;
`uvm_component_utils(apb_monitor)
    // Virtual interface
    virtual apb_if vif;

    // Analysis port to send transactions to the scoreboard
    uvm_analysis_port#(apb_seq_item) ap;

    // Constructor
    function new(string name, uvm_component parent);
        super.new(name, parent);
        ap = new("ap", this);
    endfunction

    // Build phase to check virtual interface connection
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual apb_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("APB_MON", "Virtual interface not set for APB monitor")
        end
    endfunction

    // Run phase to monitor APB signals
    task run_phase(uvm_phase phase);
        apb_seq_item tr;
       // phase.raise_objection(this);

        forever begin
            @(posedge vif.PCLK);
            if (vif.PSEL && vif.PENABLE && vif.PREADY) begin
                tr = apb_seq_item::type_id::create("tr");
                tr.addr = vif.PADDR;
                tr.write = vif.PWRITE;
                if(vif.PWRITE)
                    tr.data = vif.PWDATA;
                else
                    tr.rdata = vif.PRDATA;

                ap.write(tr);
                `uvm_info(get_type_name(), $sformatf("Monitored transaction: ADDR=0x%0h, DATA=0x%0h, WRITE=%0b", tr.addr, vif.PWRITE ? tr.data : tr.rdata, tr.write), UVM_MEDIUM)
            end
        end
      
    endtask

endclass : apb_monitor