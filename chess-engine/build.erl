-module(build).
-export([all/0, compile_folder/1, clean/0]).


build_setup() ->
    ok = ensure_ebin(),
    {_, RootDir} = file:get_cwd(),
    compile_folder(RootDir),
    RootDir.

all() ->
    ok = ensure_ebin(),
    RootDir = build_setup(),
    EngineResults = compile_folder(RootDir ++ "/engine"),
    UtilsResults = compile_folder(RootDir ++ "/utils"),

    {engine, EngineResults, utils, UtilsResults}.

ensure_ebin() ->
    case file:make_dir("ebin") of
        ok -> ok;
        {error, eexist} -> ok;
        Error -> Error
    end.

compile_folder(Path) ->
    io:format("Compiling folder: ~p \n", [Path]),
    Files = filelib:wildcard(Path ++ "/*.erl"),
    lists:map(fun(File) ->
        io:format("Compiling file: ~p. \n", [File]),
        compile:file(File, [{outdir, "ebin"}])
    end, Files).

clean() ->
    file:del_dir_r("ebin"),
    build_setup().
