%% OTP Supervision Tree Example
%% This module demonstrates the structure of an OTP supervision tree

-module(supervision_tree_12345).
-behaviour(supervisor).

%% API
-export([start_link/0, init/1]).

%% Helper macro for declaring children of supervisor
-define(SERVER, ?MODULE).

%% ===================================================================
%% API functions
%% ===================================================================

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

%% ===================================================================
%% Supervisor callbacks - This is the core of the supervision tree
%% ===================================================================

init([]) ->
    %% Define child specifications for the supervision tree
    ChildSpecs = [
        %% Example child process - in a real application this would be actual worker processes
        {example_worker, 
         {gen_server, start_link, [example_worker, [], []]},  % MFA (Module, Function, Arguments)
         permanent,    % Restart strategy: permanent, temporary, or transient
         5000,         % Shutdown timeout
         worker,       % Process type: worker or supervisor
         [example_worker] % Modules that are implemented by this child
        }
    ],
    
    %% Define the supervisor strategy
    RestartStrategy = one_for_one,  % Other options: one_for_all, rest_for_one, simple_one_for_one
    MaxRestartIntensity = 5,        % Max restarts in given time period
    MaxTimePeriod = 10,             % Time period in seconds
    
    %% Return the supervision tree specification
    {ok, {{RestartStrategy, MaxRestartIntensity, MaxTimePeriod}, ChildSpecs}}.

%% 
%% Key components of the OTP supervision tree:
%% 
%% 1. Application Behaviour: Defines how the application starts and stops
%% 2. Supervisor Behaviour: Defines how child processes are managed
%% 3. Worker Processes: Actual processes that perform the work (gen_server, gen_fsm, etc.)
%% 
%% The supervision tree provides fault-tolerance through the parent-child relationship
%% where supervisors can restart failed child processes according to defined strategies.
%%