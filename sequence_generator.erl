-module(sequence_generator).
-export([generate_and_save/0, generate_sequence/0]).

generate_sequence() ->
    % Using list comprehension to generate a sequence of squares from 1 to 10
    [X*X || X <- lists:seq(1, 10)].

generate_and_save() ->
    Sequence = generate_sequence(),
    % Generate a random filename
    RandomSuffix = integer_to_list(rand:uniform(1000000)),
    Filename = "sequence_output_" ++ RandomSuffix ++ ".txt",
    
    % Convert the sequence to a string format
    Output = io_lib:format("~p~n", [Sequence]),
    
    % Write to the file
    case file:write_file(Filename, Output) of
        ok ->
            io:format("Sequence ~p saved to file: ~s~n", [Sequence, Filename]);
        {error, Reason} ->
            io:format("Error writing file ~s: ~p~n", [Filename, Reason])
    end.