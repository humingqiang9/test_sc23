%% OTP Supervision Tree Example
%% This file contains a complete OTP application with supervision tree

-module(otp_supervision_tree_7392).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-behaviour(supervisor).
-export([start_link/0, init/1]).

%% Gen Server Worker
-behaviour(gen_server).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

%% Application API
start(_StartType, _StartArgs) ->
    otp_supervision_tree_7392_sup:start_link().

stop(_State) ->
    ok.

%% Supervisor API
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    Worker = #{id => worker,
               start => {otp_supervision_tree_7392, start_link, []},
               restart => permanent,
               shutdown => 5000,
               type => worker,
               modules => [otp_supervision_tree_7392]},
    {ok, {{one_for_one, 5, 60}, [Worker]}}.

%% Gen Server Implementation
init([]) ->
    {ok, #{}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.