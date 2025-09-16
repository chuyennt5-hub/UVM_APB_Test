class apb_seq_item extends uvm_sequence_item;
    
    // APB transaction fields
    rand bit [7:0] addr;       // Address
    rand bit [31:0] data;      // Write data
    rand bit        write; // Write flag (1 for write, 0 for read)
    bit [31:0]      rdata;      // Read data (not randomized)
    
`uvm_object_utils(apb_seq_item) // Register with UVM factory
    // Constructor
    function new(string name = "apb_seq_item");
        super.new(name);
    endfunction

    // Convert to string for debug printing
    function string convert2string();
        return $sformatf("addr: 0x%08h, data: 0x%08h, write: %0d, rdata: 0x%08h",
                                         addr, data, write, rdata);
    endfunction

endclass : apb_seq_item