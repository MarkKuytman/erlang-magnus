% Dit is een implementatie van 'tail-recursion'
-module(tail_recursions).
-export([sum/1]).
-export([factorial/1]).

% De 'overload' van de sum functie die een lijst als parameter neemt en een initiële accumulator waarde van 0 gebruikt.
sum(List) -> 
    sum(List, 0).

% De 'base-case' van de recursieve functie. Einde van de lijst bereikt, de accumulator bevat nu de totale som van alle elementen in de lijst. Deze waarde wordt teruggegeven.
sum([], Acc) ->
    Acc;

% En de tail-recursive functie die de som van de elementen in de lijst berekent. De accumulator wordt bij elke stap bijgewerkt met de waarde van het huidige element (H).
sum([H|T], Acc) ->
    sum(T, Acc + H).


factorial(N) -> 
    factorial(N, 1).

factorial(0, Acc) -> 
    Acc;

factorial(N, Acc) when N > 0 ->
    factorial(N - 1, Acc * N).


fib() -> 