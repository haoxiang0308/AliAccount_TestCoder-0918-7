%% Worker module for the random-named OTP supervision tree
-module(i65ecgpg76_worker).
-behaviour(gen_server).

%% API
-export([start_link/0, start_link/1, ping/1]).

%% Gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {name = i65ecgpg76_worker, counter = 0}).

%% ===================================================================
%% API functions
%% ===================================================================

start_link() ->
    start_link(i65ecgpg76_worker).

start_link(Name) ->
    gen_server:start_link({local, Name}, ?MODULE, [Name], []).

ping(Pid) when is_pid(Pid) ->
    gen_server:call(Pid, ping);
ping(Name) ->
    gen_server:call(Name, ping).

%% ===================================================================
%% Gen_server callbacks
%% ===================================================================

init([Name]) ->
    State = #state{name = Name},
    {ok, State}.

handle_call(ping, _From, State) ->
    NewCounter = State#state.counter + 1,
    NewState = State#state{counter = NewCounter},
    {reply, {pong, State#state.name, NewCounter}, NewState};

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(Reason, State) ->
    io:format("Worker ~p terminating: ~p~n", [State#state.name, Reason]),
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

%% ===================================================================
%% Additional utility functions
%% ===================================================================

get_counter(Pid) when is_pid(Pid) ->
    gen_server:call(Pid, get_counter);
get_counter(Name) ->
    gen_server:call(Name, get_counter).

reset_counter(Pid) when is_pid(Pid) ->
    gen_server:cast(Pid, reset_counter);
reset_counter(Name) ->
    gen_server:cast(Name, reset_counter).