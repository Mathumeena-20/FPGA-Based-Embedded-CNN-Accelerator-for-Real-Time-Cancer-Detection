class cnn_data_sequence_item extends uvm_sequence_item;

`uvm_object_utils(cnn_data_sequence_item)

rand bit [31:0] data;
rand bit [15:0] addr;

function new(string name = "cnn_data_sequence_item");
    super.new(name);
endfunction

endclass
