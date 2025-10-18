%% Randomly named file containing complete OTP supervision tree
-module(i65ecgpg76).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API for supervisor
-export([start_worker/0, get_worker_pid/0]).

%% Internal API
-export([start_supervisor/0]).

%% Define a record for internal state if needed
-record(state, {}).

%% ===================================================================
%% Application callbacks
%% ===================================================================

start(_StartType, _StartArgs) ->
    start_supervisor().

stop(_State) ->
    supervisor:terminate_child(i65ecgpg76_sup, i65ecgpg76_worker),
    supervisor:delete_child(i65ecgpg76_sup, i65ecgpg76_worker),
    ok.

%% ===================================================================
%% API functions
%% ===================================================================

start_worker() ->
    supervisor:start_child(i65ecgpg76_sup, worker_spec()).

get_worker_pid() ->
    case whereis(i65ecgpg76_worker) of
        undefined -> 
            {error, not_found};
        Pid -> 
            {ok, Pid}
    end.

%% ===================================================================
%% Internal functions
%% ===================================================================

start_supervisor() ->
    SupSpec = {
        i65ecgpg76_sup, 
        {supervisor, start_link, [{local, i65ecgpg76_sup}, ?MODULE, []]}, 
        permanent, 
        infinity, 
        supervisor, 
        [?MODULE]
    },
    
    % Start the top-level supervisor
    {ok, _Pid} = supervisor:start_child(element(1, SupSpec), [SupSpec]),
    
    % Start initial workers under the supervisor
    ChildSpec = worker_spec(),
    supervisor:start_child(i65ecgpg76_sup, ChildSpec),
    
    {ok, self()}.

worker_spec() ->
    {
        i65ecgpg76_worker,
        {i65ecgpg76_worker, start_link, []},
        permanent,
        5000,
        worker,
        [i65ecgpg76_worker]
    }.

%% ===================================================================
%% Supervisor callback for child specifications
%% ===================================================================

init([]) ->
    RestartStrategy = one_for_one,
    MaxRestarts = 1000,
    MaxTime = 3600,
    
    % Define child specifications for the supervisor
    ChildSpecs = [
        {
            i65ecgpg76_worker,
            {i65ecgpg76_worker, start_link, []},
            permanent,
            5000,
            worker,
            [i65ecgpg76_worker]
        }
    ],
    
    {ok, {{RestartStrategy, MaxRestarts, MaxTime}, ChildSpecs}}.

%% Additional functions for managing the supervision tree
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Function to restart a worker
restart_worker(Name) ->
    supervisor:terminate_child(i65ecgpg76_sup, Name),
    supervisor:restart_child(i65ecgpg76_sup, Name).

%% Function to remove a worker
remove_worker(Name) ->
    supervisor:terminate_child(i65ecgpg76_sup, Name),
    supervisor:delete_child(i65ecgpg76_sup, Name).

%% Function to add a new worker
add_worker(Name) ->
    ChildSpec = {
        Name,
        {i65ecgpg76_worker, start_link, [Name]},
        permanent,
        5000,
        worker,
        [i65ecgpg76_worker]
    },
    supervisor:start_child(i65ecgpg76_sup, ChildSpec).