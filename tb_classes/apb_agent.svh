// File: apb_agent.svh

class apb_agent extends uvm_agent;
`uvm_component_utils(apb_agent)
    // Virtual interface
    virtual apb_if vif;

    // Components
    apb_driver drv;
    apb_sequencer seqr;
    apb_monitor mon;

    // Constructor
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    // Build phase
    function void build_phase(uvm_phase phase);
        // Instantiate components
        drv = apb_driver::type_id::create("drv", this);
        seqr = apb_sequencer::type_id::create("seqr", this);
        mon = apb_monitor::type_id::create("mon", this);
        // Get virtual interface from config DB
        uvm_config_db#(virtual apb_if)::set(this, "drv", "vif", vif);
        uvm_config_db#(virtual apb_if)::set(this, "mon", "vif", vif);
        // Connect driver and sequencer
    endfunction

    // Start the agent
    function void connect_phase(uvm_phase phase);
        drv.seq_item_port.connect(seqr.seq_item_export);
       
    endfunction

endclass : apb_agent