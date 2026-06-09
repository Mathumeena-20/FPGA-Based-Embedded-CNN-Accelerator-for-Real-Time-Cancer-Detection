function output = uart_transmitter(input)

disp('uart_transmitter module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('uart_transmitter completed.');

end
