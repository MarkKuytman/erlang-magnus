-module(build).
-export([all/0, compile_folder/1, clean/0]).

% Deze module bevat functies voor het compileren van alle bronbestanden in de 'engine' en 'utils' mappen, 
% evenals een functie om de 'ebin' map schoon te maken.

% Dit is een helperfunctie die wordt aangeroepen om de build-omgeving voor te bereiden.
build_setup() ->
    ok = ensure_ebin(),
    {_, RootDir} = file:get_cwd(),
    compile_folder(RootDir),
    RootDir.

% Dit is de hoofdfunctie die wordt aangeroepen om het buildproces te starten.
all() ->
    ok = ensure_ebin(),
    RootDir = build_setup(),
    EngineResults = compile_folder(RootDir ++ "/engine"),
    UtilsResults = compile_folder(RootDir ++ "/utils"),

    {engine, EngineResults, utils, UtilsResults}.

% Dit is een helperfunctie die ervoor zorgt dat de 'ebin' map bestaat voordat we proberen te compileren.
ensure_ebin() ->
    case file:make_dir("ebin") of
        ok -> ok;
        {error, eexist} -> ok;
        Error -> Error
    end.

% Deze functie compileert alle .erl bestanden in de opgegeven map en plaatst de gecompileerde .beam bestanden in de 'ebin' map.
compile_folder(Path) ->
    io:format("Compiling folder: ~p \n", [Path]),
    Files = filelib:wildcard(Path ++ "/*.erl"),
    lists:map(fun(File) ->
        io:format("Compiling file: ~p. \n", [File]),
        compile:file(File, [{outdir, "ebin"}])
    end, Files).

% Deze functie ruimt de 'ebin' map op door deze te verwijderen, 
% en roept vervolgens build_setup() aan om de omgeving opnieuw voor te bereiden.
clean() ->
    file:del_dir_r("ebin"),
    build_setup().
