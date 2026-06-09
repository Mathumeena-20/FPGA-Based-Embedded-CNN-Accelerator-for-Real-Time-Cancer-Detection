module debug_monitor;

initial begin
    $display("debug_monitor simulation started");
    #100;
    $display("debug_monitor simulation completed");
    $finish;
end

endmodule
