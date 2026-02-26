-module(build).
-export([all/0, compile_folder/1, clean/0]).

all() ->
    ok = ensure_ebin(),
    {_, RootDir} = file:get_cwd(),
    EngineResults = compile_folder(RootDir ++ "/engine"),

    {engine, EngineResults}.
    

ensure_ebin() ->
    case file:make_dir("ebin") of
        ok -> ok;
        {error, eexist} -> ok;
        Error -> Error
    end.

compile_folder(Folder) ->
    io:format("Compiling folder: ~p \n", [Folder]),
    Files = filelib:wildcard(Folder ++ "/*.erl"),
    lists:map(fun(File) ->
        io:format("Compiling file: ~p. \n", [File]),
        compile:file(File, [{outdir, "ebin"}])
    end, Files).

clean() ->
    file:del_dir_r("ebin").