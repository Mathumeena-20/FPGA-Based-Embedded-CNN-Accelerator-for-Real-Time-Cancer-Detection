function output = dma_dataflow_model(input)

disp('dma_dataflow_model module running...');

if nargin == 0
    input = rand(224,224);
end

output = input;

disp('dma_dataflow_model completed.');

end
