%% OTP Application with Supervisor Tree
%%
%% This module demonstrates a basic OTP application structure with a supervisor tree.
%% The application includes:
%% - An application callback module (simple_app)
%% - A supervisor module (simple_app_sup) 
%% - A worker process module (simple_worker)

-module(otp_sup_tree_12345).

%% This is a simple representation of the OTP application supervisor tree:
%%
%%                    Application
%%                        |
%%                  simple_app_sup (Supervisor)
%%                        |
%%                  simple_worker (Gen Server)
%%
%% The supervisor uses a one_for_one restart strategy, meaning if a child process
%% dies, only that process will be restarted. The intensity is 5 and period is 10,
%% which means the supervisor will restart a child process a maximum of 5 times
%% within a 10-second period.
%%
%% File created to demonstrate OTP supervisor tree structure.

-export([description/0]).

description() ->
    "OTP Supervisor Tree Example with Application -> Supervisor -> Worker".

%% The actual OTP modules are:
%% 
%% 1. simple_app.erl - Application behavior module
%% 2. simple_app_sup.erl - Supervisor behavior module  
%% 3. simple_worker.erl - Gen Server worker process
%%
%% To run this application:
%% 1. Compile all modules: erlc *.erl
%% 2. Start Erlang shell: erl
%% 3. Start the application: application:start(simple_app).