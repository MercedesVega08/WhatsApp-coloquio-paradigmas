-module(bot_behaviour).

-callback iniciar() -> ok.
-callback responder(string()) -> string().