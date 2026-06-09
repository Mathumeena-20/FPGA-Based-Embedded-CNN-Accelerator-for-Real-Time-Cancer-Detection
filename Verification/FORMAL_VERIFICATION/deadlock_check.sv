module deadlock_check;

initial begin
    $display("deadlock_check simulation started");
    #100;
    $display("deadlock_check simulation completed");
    $finish;
end

endmodule
