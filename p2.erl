-module(p2).
-export([start/0]).

% team: Qianlin Cui, Dylan Zhao

start() ->
    loop().

loop() ->
    {ok, Num} = io:read("Enter a number: "),
    case Num of
        0 ->
            io:format("0~n");
        _ ->
            compute(Num),
            loop()
    end.

compute(Num) when not is_integer(Num) ->
    io:format("not an integer~n");
compute(Num) when Num < 0 ->
    Result = math:pow(abs(Num), 7),
    io:format("~w~n", [Result]);
compute(Num) when Num > 0 ->
    case Num rem 7 of
        0 ->
            Result = math:pow(Num, 1/5),
            io:format("~w~n", [Result]);
        _ ->
            Result = factorial(Num),
            io:format("~w~n", [Result])
    end.

factorial(0) -> 1;
factorial(N) -> N * factorial(N - 1).

