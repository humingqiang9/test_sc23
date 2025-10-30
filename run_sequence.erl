#!/usr/bin/env escript
%%! -smp enable -sname sequence_generator

main(_) ->
    % Compile the sequence_generator module
    {ok, sequence_generator} = compile:file("sequence_generator.erl"),
    
    % Load the module
    code:load_file(sequence_generator),
    
    % Call the function to generate sequence and save to random file
    sequence_generator:generate_and_save().