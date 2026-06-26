-module(whatsApp).

-export([chat/1, recibe/1, envio/2, version_nueva/1]).

chat(MiNombre) -> 
    Pid = spawn(whatsApp, recibe, [0]),
    global:register_name(MiNombre, Pid),
    io:format("Inicializando como ~p ~n", [MiNombre]). 

recibe(Acum) -> 
    receive
        {mensaje, Texto} ->
            io:format("~s~n", [Texto]), 
            recibe(Acum + 1); 
            
        actualizar -> 
            io:format("Me he actualizado!!!~n"), 
            whatsApp:version_nueva(Acum)            
    end. 

envio(Destinatario, Texto) -> 
    global:send(Destinatario, {mensaje, Texto}),
    ok. 

version_nueva(Acum) ->
    receive
       {mensaje, Texto} ->
            io:format("Soy una actualización molesta, muajaja!!  ~s~n", [Texto]), 
            whatsApp:version_nueva(Acum + 1); 
            
        actualizar -> 
            io:format("Me he actualizado!!!~n"),
            whatsApp:recibe(Acum)
    end.