-module(simple_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% ===================================================================
%% API functions
%% ===================================================================

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% ===================================================================
%% Supervisor callbacks
%% ===================================================================

init([]) ->
    %% Define child specifications
    ChildSpecs = [
        {simple_worker,
         {simple_worker, start_link, []},
         permanent,
         5000,
         worker,
         [simple_worker]}
    ],
    
    %% Return supervisor flags and child specifications
    RestartStrategy = one_for_one,
    MaxRestarts = 1000,
    MaxTime = 3600,
    
    {ok, {{RestartStrategy, MaxRestarts, MaxTime}, ChildSpecs}}.