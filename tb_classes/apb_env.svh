

class apb_env extends uvm_env;
`uvm_component_utils(apb_env)
    // Declare components
    apb_agent agent;
    apb_scoreboard scoreboard;

    // Virtual interface
    virtual apb_if vif;

    // Constructor
    function new(string name , uvm_component parent);
        super.new(name, parent);
    endfunction

    // Build phase
    function void build_phase(uvm_phase phase);
        

        // Instantiate agent and scoreboard
        agent = apb_agent::type_id::create("agent", this);
        scoreboard = apb_scoreboard::type_id::create("scoreboard", this);
        agent.vif = vif;
           
    endfunction

    // Connect phase
    function void connect_phase(uvm_phase phase);
        // Connect monitor's analysis port to scoreboard's analysis export
        agent.mon.ap.connect(scoreboard.monitor_export);
    endfunction

endclass : apb_env
 