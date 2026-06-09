class cnn_data_coverage extends uvm_component;

`uvm_component_utils(cnn_data_coverage)

function new(string name, uvm_component parent);
    super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("cnn_data_coverage", "Build phase executed", UVM_LOW)
endfunction

task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    `uvm_info("cnn_data_coverage", "Run phase started", UVM_LOW)
    #100;
    `uvm_info("cnn_data_coverage", "Run phase completed", UVM_LOW)
    phase.drop_objection(this);
endtask

endclass
