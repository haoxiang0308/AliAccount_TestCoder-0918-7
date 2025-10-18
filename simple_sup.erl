-module(simple_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children of supervisor
-define(SERVER, ?MODULE).

%% ===================================================================
%% API functions
%% ===================================================================

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

%% ===================================================================
%% Supervisor callbacks
%% ===================================================================

init([]) ->
    ChildSpecs = [
        {simple_worker, {simple_worker, start_link, []},
         permanent, 5000, worker, [simple_worker]}
    ],
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.