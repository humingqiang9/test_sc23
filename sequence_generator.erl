-module(sequence_generator).
-export([generate_and_save/0, generate_and_save/1]).

% Generate a sequence using list comprehension and save to a file with random name
generate_and_save() ->
    % Generate a random filename
    RandomName = generate_random_filename(),
    generate_and_save(RandomName).

% Generate a sequence using list comprehension and save to specified file
generate_and_save(Filename) ->
    % Using list comprehension to generate a sequence (e.g., squares of numbers 1 to 10)
    Sequence = [X * X || X <- lists:seq(1, 10)],
    
    % Convert the sequence to a string for writing to file
    Content = io_lib:format("~p~n", [Sequence]),
    
    % Write to the file
    case file:write_file(Filename, Content) of
        ok ->
            io:format("Sequence ~p saved to file: ~s~n", [Sequence, Filename]);
        {error, Reason} ->
            io:format("Error writing to file ~s: ~p~n", [Filename, Reason])
    end.

% Helper function to generate a random filename
generate_random_filename() ->
    % Get current timestamp for uniqueness
    {MegaSecs, Secs, MicroSecs} = os:timestamp(),
    Timestamp = integer_to_list(MegaSecs) ++ integer_to_list(Secs) ++ integer_to_list(MicroSecs),
    "sequence_" ++ Timestamp ++ ".txt".