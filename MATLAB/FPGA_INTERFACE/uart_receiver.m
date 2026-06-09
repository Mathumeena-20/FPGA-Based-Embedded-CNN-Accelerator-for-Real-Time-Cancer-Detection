function output = uart_receiver(input)

disp('uart_receiver module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('uart_receiver completed.');

end
