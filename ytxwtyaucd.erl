-module(ytxwtyaucd).
-behaviour(gen_server).

%% @doc Simple gen_server for managing state
%% This server provides basic operations to get and update its internal state.
%%
%% Example usage:
%%   {ok, Pid} = ytxwtyaucd:start_link("initial data"),
%%   Data = ytxwtyaucd:get_state(Pid),
%%   ytxwtyaucd:update_state(Pid, "new data"),
%%   ytxwtyaucd:stop(Pid).
%% @end

%% API
-export([start_link/1, stop/1, get_state/1, update_state/2]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {data}).

%%%===================================================================
%%% API
%%%===================================================================

%% @doc Starts the server with initial data
%% @spec start_link(InitialData) -> {ok, Pid} | ignore | {error, Error}
start_link(InitialData) ->
    gen_server:start_link(?MODULE, InitialData, []).

%% @doc Stops the server
%% @spec stop(Pid) -> ok
stop(Pid) ->
    gen_server:stop(Pid).

%% @doc Gets the current state of the server
%% @spec get_state(Pid) -> State
get_state(Pid) ->
    gen_server:call(Pid, get_state).

%% @doc Updates the state of the server
%% @spec update_state(Pid, NewData) -> ok
update_state(Pid, NewData) ->
    gen_server:call(Pid, {update_state, NewData}).

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================

%% @doc Initializes the server with initial data
%% @private
init(InitialData) ->
    {ok, #state{data = InitialData}}.

%% @doc Handles calls to the server
%% @private
handle_call(get_state, _From, State) ->
    {reply, State#state.data, State};
handle_call({update_state, NewData}, _From, State) ->
    NewState = State#state{data = NewData},
    {reply, ok, NewState};
handle_call(_Request, _From, State) ->
    {reply, {error, unknown_request}, State}.

%% @doc Handles casts to the server
%% @private
handle_cast(_Msg, State) ->
    {noreply, State}.

%% @doc Handles info messages
%% @private
handle_info(_Info, State) ->
    {noreply, State}.

%% @doc Cleans up when the server terminates
%% @private
terminate(_Reason, _State) ->
    ok.

%% @doc Handles code changes
%% @private
code_change(_OldVsn, State, _Extra) ->
    {ok, State}.