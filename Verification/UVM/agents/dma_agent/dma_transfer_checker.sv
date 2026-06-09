class dma_transfer_checker extends uvm_component;

`uvm_component_utils(dma_transfer_checker)

function new(string name, uvm_component parent);
    super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("dma_transfer_checker", "Build phase executed", UVM_LOW)
endfunction

task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    `uvm_info("dma_transfer_checker", "Run phase started", UVM_LOW)
    #100;
    `uvm_info("dma_transfer_checker", "Run phase completed", UVM_LOW)
    phase.drop_objection(this);
endtask

endclass
