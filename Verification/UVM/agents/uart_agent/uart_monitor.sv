class uart_monitor extends uvm_component;

`uvm_component_utils(uart_monitor)

function new(string name, uvm_component parent);
    super.new(name, parent);
endfunction

function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("uart_monitor", "Build phase executed", UVM_LOW)
endfunction

task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    `uvm_info("uart_monitor", "Run phase started", UVM_LOW)
    #100;
    `uvm_info("uart_monitor", "Run phase completed", UVM_LOW)
    phase.drop_objection(this);
endtask

endclass
