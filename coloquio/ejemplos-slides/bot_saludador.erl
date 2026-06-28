-module(bot_saludador).
-behaviour(bot_behaviour).
-export([iniciar/0, responder/1]).

iniciar() ->
    io:format("Hola, soy lib y soy un bot muy amigable!!! ~n"),
    ok.

responder("") -> 
    "Estoy esperando tu respuesta, estoy ansioso por ella!!";

responder(Respuesta) ->
    Respuesta_Pulida = string:lowercase(Respuesta),
    evaluacion(Respuesta_Pulida).
    
evaluacion("hola") ->
    "Es un placer conocerte!!";

evaluacion("como estas") ->
    "Yo estoy muy bien, muchas gracias por preguntar!!!\n"
    "¿Y vos cómo estaś?";

evaluacion("bien") ->
    "Genial!! Me alegro mucho!! ~n";

evaluacion("mal") ->
    "Uy, qué ha pasado?";

evaluacion(_) ->
    "Lo lamento pero no soy tan inteligente aún, no entiendo lo que dijiste.".

