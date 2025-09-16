class apb_test extends uvm_test;

  `uvm_component_utils(apb_test)  // Register the test with UVM

  apb_env env;// instance of environment
  virtual apb_if vif;// virtual interface handle

// constructor
  function new(string name = "apb_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

// build phase
  function void build_phase(uvm_phase phase);

    if (!uvm_config_db#(virtual apb_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "virtual interface not found");// get virtual interface from config DB

    env = apb_env::type_id::create("env", this);// instance of environment
    env.vif = vif;// connect interface to environment
  endfunction
// run phase
  task run_phase(uvm_phase phase);
    apb_sequence seq;// instance of sequence
    seq = apb_sequence::type_id::create("seq");// instance of sequence
    phase.raise_objection(this);
    seq.start(env.agent.seqr);
    repeat (10) @(posedge vif.PCLK);//lặp lại 10 lần
    phase.drop_objection(this);// bạn thông báo cho UVM rằng bạn muốn giữ phase (thường là run_phase) tiếp tục cho đến khi bạn hoàn thành các hoạt động kiểm tra hoặc mô phỏng
  endtask


endclass : apb_test
