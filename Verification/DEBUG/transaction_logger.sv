module transaction_logger;

initial begin
    $display("transaction_logger simulation started");
    #100;
    $display("transaction_logger simulation completed");
    $finish;
end

endmodule
