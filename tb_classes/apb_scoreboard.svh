class apb_scoreboard extends uvm_component;
    `uvm_component_utils(apb_scoreboard)

    uvm_analysis_imp #(apb_seq_item, apb_scoreboard) monitor_export;

    // associative array of registers
    bit [31:0] ref_mem [bit [7:2]];

    function new(string name, uvm_component parent);
        super.new(name, parent);
        monitor_export = new("monitor_export", this);
    endfunction

    // this called whenever monitor sends a transaction
    function void write(apb_seq_item tr);
        `uvm_info(get_type_name(), $sformatf("Scoreboard received transaction: %s", tr.convert2string()), UVM_MEDIUM)
        if (tr.write) begin
            ref_mem[tr.addr] = tr.data;
            `uvm_info("SCOREBOARD", $sformatf("WRITE: addr=%h data=%h", tr.addr, tr.data), UVM_LOW)
        end else begin
            bit [31:0] exp = ref_mem.exists(tr.addr) ? ref_mem[tr.addr] : '0;
            if (tr.rdata !== exp)
                `uvm_error("SCOREBOARD", $sformatf("READ MISMATCH: addr=%h expected=%h got=%h", tr.addr, exp, tr.rdata))
            else
                `uvm_info("SCOREBOARD", $sformatf("READ OK: addr=%h data=%h", tr.addr, tr.rdata), UVM_LOW)
        end
    endfunction
endclass: apb_scoreboard
