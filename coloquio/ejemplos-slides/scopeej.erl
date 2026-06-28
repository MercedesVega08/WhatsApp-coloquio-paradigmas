-module(scopeej).
-export([procesar/1, imprimir_otra/0]).

procesar(X) ->
    Y = X +1,
    Y.

imprimir_otra() ->
    io:format("~s ~n", Y),
    ok.
