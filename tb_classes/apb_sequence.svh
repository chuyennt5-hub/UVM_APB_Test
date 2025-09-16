// File: apb_sequence.svh

class apb_sequence extends uvm_sequence #(apb_seq_item);

    `uvm_object_utils(apb_sequence)

    // Constructor
    function new(string name ="apb_sequence");
        super.new(name);
    endfunction

    // Body task
    task body();
    apb_seq_item  tr;

    tr = apb_seq_item::type_id::create("tr", , get_full_name());// Create a new sequence item
    tr.addr  = 6'h01;
    tr.write = 1;
    tr.data  = 32'hDEADBEEF;
    start_item(tr);// Start the item
    finish_item(tr);// Finish the item

    `uvm_info(get_type_name(), $sformatf("Sent transaction: %s", tr.convert2string()), UVM_LOW)

    // tr = apb_seq_item::type_id::create("tr_read", , get_full_name());
    // tr.addr  = 6'h01;
    // tr.write = 0;
    // start_item(tr);
    // finish_item(tr);

    // tr = apb_seq_item::type_id::create("tr", , get_full_name());
    // tr.addr  = 6'h02;
    // tr.write = 1;
    // tr.data  = 32'hAAAABBBB;
    // start_item(tr);
    // finish_item(tr);

    // tr = apb_seq_item::type_id::create("tr_read", , get_full_name());
    // tr.addr  = 6'h02;
    // tr.write = 0;
    // start_item(tr);
    // finish_item(tr);

    // tr = apb_seq_item::type_id::create("tr_read", , get_full_name());
    // tr.addr  = 6'h04;
    // tr.write = 0;
    // start_item(tr);
    // finish_item(tr);
    endtask
// hàm random
   /*  task body_2();
    rand int unsigned num_tran=10;
    constrain num_tran_c {num_tran inside {[1:20]}};
    endtask */

endclass : apb_sequence

