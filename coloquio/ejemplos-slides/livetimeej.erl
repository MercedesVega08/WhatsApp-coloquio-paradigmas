-module(livetimeej).
-export([bucle_actor/1]).

bucle_actor(Estado) -> 
    receive
      {incrementar, Valor} ->
        NuevoEstado = Estado + Valor,
        io:format("Valor: ~p ~n", [NuevoEstado]),
        bucle_actor(NuevoEstado)
    end.