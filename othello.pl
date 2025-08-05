/* ------------------------------------------------------- */
%
%    D7012E Declarative languages
%    Luleå University of Technology
%
%    Student full name: Gustav Österdahl Norström
%    Student user id  : gusste-9
%
/* ------------------------------------------------------- */
not(Func):-Func,!,fail.
not(_).

%testfunction
human(per).
%legal move tests
lm([1,1]).
lm([0,0]).
lm([2,7]).
lm([1,1]).
lm([0,2]).
lm([1,5]).


%do not chagne the follwoing line!
:- ensure_loaded('play.pl').


% DO NOT CHANGE THIS BLOCK OF COMMENTS. 
%
% /* ------------------------------------------------------ */
%               IMPORTANT! PLEASE READ THIS SUMMARY:
%       This files gives you some useful helpers (set &get).
%       Your job is to implement several predicates using
%       these helpers. Feel free to add your own helpers if
%       needed, as long as you write comments (documentation)
%       for all of them. 
%
%       Implement the following predicates at their designated
%       space in this file. You might like to have a look at
%       the file  ttt.pl  to see how the implementations is
%       done for game tic-tac-toe.
%
%          * initialize(InitialState,InitialPlyr).
%          * winner(State,Plyr) 
%          * tie(State)
%          * terminal(State) 
%          * moves(Plyr,State,MvList)
%          * nextState(Plyr,Move,State,NewState,NextPlyr)
%          * validmove(Plyr,State,Proposed)
%          * h(State,Val)  (see question 2 in the handout)
%          * lowerBound(B)
%          * upperBound(B)
% /* ------------------------------------------------------ */







% /* ------------------------------------------------------ */

% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
% We use the following State Representation: 
% [Row0, Row1 ... Rown] (ours is 6x6 so n = 5 ).
% each Rowi is a LIST of 6 elements '.' or '1' or '2' as follows: 
%    . means the position is  empty
%    1 means player one has a stone in this position
%    2 means player two has a stone in this position. 





% DO NOT CHANGE THE COMMENT BELOW.
%
% given helper: Inital state of the board

initBoard([ [.,.,.,.,.,.], 
            [.,.,.,.,.,.],
	    	[.,.,1,2,.,.], 
	    	[.,.,2,1,.,.], 
            [.,.,.,.,.,.], 
	    	[.,.,.,.,.,.] ]).

% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%%%%% IMPLEMENT: initialize(...)%%%%%%%%%%%%%%%%%%%%%
%%% Using initBoard define initialize(InitialState,InitialPlyr). 
%%%  holds iff InitialState is the initial state and 
%%%  InitialPlyr is the player who moves first. 

initialize(InitialState,1):- initBoard(InitialState).

% initialize(InitialState,1):- flipRLtop(InitialState). %works
% initialize(InitialState,1):- flipLRbottom(InitialState). %works
% initialize(InitialState,1):- flipTBleft(InitialState).% works
% initialize(InitialState,1):- flipBTright(InitialState). % works
% initialize(InitialState,1):- flipDiagULtoLR(InitialState). %works
% initialize(InitialState,1):- flipDiagURtoLL(InitialState). %works
% initialize(InitialState,1):- noMovesNoFlipsA(InitialState). %works
% initialize(InitialState,1):- noMovesNoFlipsB(InitialState). %works
% initialize(InitialState,1):- flipLRonly1(InitialState). %works
% initialize(InitialState,1):- flipAll8Dirs1(InitialState). %works
% initialize(InitialState,1):- flipAll8Dirs2(InitialState). %works
% initialize(InitialState,1):- tieInTwoMovesFullBoard(InitialState). %works
% initialize(InitialState,1):- tieFourEmptyInCorners(InitialState). %works
% initialize(InitialState,1):- tieFourEmptyOnBorders(InitialState). %works


% initialize(InitialState,1):- tieFourEmptyOnly1canMove(InitialState). %works
% initialize(InitialState,1):- tie30emptyOnly1canMove(InitialState). %works
% initialize(InitialState,1):- tie30emptyOnly2canMove(InitialState). %works
% initialize(InitialState,1):- winInTwoMovesFullBoard(InitialState). %works
% initialize(InitialState,1):- onlyTwos(InitialState). %works
% initialize(InitialState,1):- onlyOnes(InitialState). %works
% initialize(InitialState,1):- forcing2toDoNullMove(InitialState). %works
%works except for the fact that the test is wrong
% it says:player 2 has no move, but 1 has two; then 1 wins. The game ends with only 1's, so 2 wins.
% initialize(InitialState,1):- forcing1toDoNullMoves(InitialState).%works
%same issue here, the text is wrong.



% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%winner(...)%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% define winner(State,Plyr) here.  
%     - returns winning player if State is a terminal position and
%     Plyr has a higher score than the other player 

winner(State,Plyr):-
					terminal(State), decideWinner(State,Plyr).%
% setof(Point,get(NewState,Point,1),P1Score),length(P1Score,Score).
% decideWinner(State, Plyr) :-
%     (setof(P1, get(State, P1, 1), P1List) -> length(P1List, P1Score) ; P1Score = 0),
%     (setof(P2, get(State, P2, 2), P2List) -> length(P2List, P2Score) ; P2Score = 0),
%     format("decideWinner: P1 = ~w, P2 = ~w~n", [P1Score, P2Score]),
%     ( P1Score < P2Score).
%problem found: if i do ->Plyr = 2 it breaks.

decideWinner(State, Plyr) :-
    (setof(P1, get(State, P1, 1), P1List) -> length(P1List, P1Score) ; P1Score = 0 ),
    (setof(P2, get(State, P2, 2), P2List) -> length(P2List, P2Score) ; P2Score = 0 ),
	% format("decideWinner: P1 = ~w, P2 = ~w~n", [P1Score, P2Score]),
	% write(Plyr),
	(P2Score<P1Score -> Plyr = 2 ; (P2Score>P1Score  -> Plyr = 1)).
						 %getall board elements with 1/2 on them,
						 %count em and return the lowest or false if tie

% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%tie(...)%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% define tie(State) here. 
%    - true if terminal State is a "tie" (no winner) 


tie(State) :- %write('in tie \n'), 
			  terminal(State),not(decideWinner(State,_)).



% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%terminal(...)%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% define terminal(State). 
%   - true if State is a terminal   

% terminal(State):-(moves(1,State,[n])),(moves(2,State,[n])).
terminal(State):-
	% moves(1,State,[n]),
	% moves(2,State,[n]).
	not(setof([X,Y],(validmove(1,State,[X,Y])),MvList)),
	not(setof([X,Y],(validmove(2,State,[X,Y])),MvList)).

% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%showState(State)%%%%%%%%%%%%%%%%%%%%%%%%%%
%% given helper. DO NOT  change this. It's used by play.pl
%%
showState( G ) :- 
	printRows( G ). 
 
printRows( [] ). 
printRows( [H|L] ) :- 
	printList(H),
	nl,
	printRows(L). 

printList([]).
printList([H | L]) :-
	write(H),
	write(' '),
	printList(L).
% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%moves(Plyr,State,MvList)%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 
%% define moves(Plyr,State,MvList). 
%   - returns list MvList of all legal moves Plyr can make in State
%
moves(Plyr,State,MvList):- (setof([X,Y],(validmove(Plyr,State,[X,Y])),MvList),!).
% moves(_, _, [n]).
moves(Plyr,State,Move):-not(setof([X,Y],(validmove(Plyr,State,[X,Y])),MvList))->Move=[n].
% legalMove(Move,State,Plyr). %to be defined so that a move is legal if it is next to an opponents piece and has a friendly piece on the other end somewhere.
% define as validmove below



% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%nextState(Plyr,Move,State,NewState,NextPlyr)%%%%%%%%%%%%%%%%%%%%
%% 
%% define nextState(Plyr,Move,State,NewState,NextPlyr). 
%   - given that Plyr makes Move in State, it determines NewState (i.e. the next 
%     state) and NextPlayer (i.e. the next player who will move).
%

% testBoard3(X),nextState(2,[3,3],X,NewState,Z),showState(X),write(" \n"),showState(NewState).
%Use that line to test the nextState. it flips the board pieces as they should.


nextState(Plyr,n,State,NewState,NextPlyr):-(otherPlayer(Plyr,NextPlyr))->NewState=State.
nextState(Plyr,[n],State,NewState,NextPlyr):-(otherPlayer(Plyr,NextPlyr))->NewState=State.

nextState(Plyr,Move,State,NewState,NextPlyr):-otherPlayer(Plyr,NextPlyr), swapColors(Plyr, State, Move, NewState).
% nextState(A,B,C,D,E):-write('plyr'),write(A),write('\n Move: '),write(B).
swapColors(Plyr,State,[X,Y],NewState):-set(State,State0,[X,Y],Plyr), %sets the chosen move on the board, the rest are the flips.
										swapColorsInDirection(Plyr,State0,[X,Y],[0,-1], State1),   %North
										swapColorsInDirection(Plyr,State1,[X,Y],[1,-1], State2),   %NorthEast
										swapColorsInDirection(Plyr,State2,[X,Y],[1,0],  State3),   %East
										swapColorsInDirection(Plyr,State3,[X,Y],[1,1],  State4),   %SouthEast
										swapColorsInDirection(Plyr,State4,[X,Y],[0,1],  State5),   %South
										swapColorsInDirection(Plyr,State5,[X,Y],[-1,1], State6),   %SouthWest
										swapColorsInDirection(Plyr,State6,[X,Y],[-1,0], State7),   %West
										swapColorsInDirection(Plyr,State7,[X,Y],[-1,-1],NewState). %NorthWest




swapColorsInDirection(Plyr,State,[X,Y],[DirX,DirY],State):-
	not(validDirection(Plyr,State,[X,Y],[DirX,DirY])).
swapColorsInDirection(Plyr,State,[X,Y],[DirX,DirY],NewState):-
	validDirection(Plyr,State,[X,Y],[DirX,DirY]),
	otherPlayer(Plyr,Px),	
	X1 is X+DirX,Y1 is Y+DirY,
	get(State,[X1,Y1],Px),set(State,NewState2,[X1,Y1],Plyr),
	swapColorsInDirection(Plyr,NewState2,[X1,Y1],[DirX,DirY],NewState).


% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%validmove(Plyr,State,Proposed)%%%%%%%%%%%%%%%%%%%%
%% 
%% define validmove(Plyr,State,Proposed). 
%   - true if Proposed move by Plyr is valid at State.

validmove(Plyr,State,[X,Y]):-    
							% safe_index(X), safe_index(Y),
							get(State,[X,Y],('.')),
						   (validDirection(Plyr,State,[X,Y],[0,-1]); %North
							validDirection(Plyr,State,[X,Y],[1,-1]); %NorthEast
							validDirection(Plyr,State,[X,Y],[1,0]);  %East
							validDirection(Plyr,State,[X,Y],[1,1]);  %SouthEast
							validDirection(Plyr,State,[X,Y],[0,1]);  %South
							validDirection(Plyr,State,[X,Y],[-1,1]); %SouthWest
							validDirection(Plyr,State,[X,Y],[-1,0]); %West
							validDirection(Plyr,State,[X,Y],[-1,-1]) %NorthWest
							).
							% validNorth(Plyr,State,[X,Y]).
							% ;validNorthEast(Plyr,State,[X,Y])
							% ;validEast(Plyr,State,[X,Y])
							% ;validSouthEast(Plyr,State,[X,Y])
							% ;validSouth(Plyr,State,[X,Y])
							% ;validSouthWest(Plyr,State,[X,Y])
							% ;validWest(Plyr,State,[X,Y])
							% ;validNorthWest(Plyr,State,[X,Y]).
validmove(Plyr,State,[n]):-moves(Plyr,State,[n]).


validDirection(P,State,[X,Y],[DirX,DirY]):-
    % safe_index(X), safe_index(Y),
	otherPlayer(P,Px),
	X1 is X+DirX,
	X2 is X+(DirX*2),
	Y1 is Y+DirY,
	Y2 is Y+(DirY*2),
	safe_index(X1), safe_index(Y1),
	safe_index(X2), safe_index(Y2),

	get(State,[X1,Y1],Px),
	get(State,[X2,Y2],P).
validDirection(P,State,[X,Y],[DirX,DirY]):-

	otherPlayer(P,Px),
	X1 is X+DirX,
	Y1 is Y+DirY,
	safe_index(X1), safe_index(Y1),

	get(State,[X1,Y1],Px),
	validDirection(P,State,[X1,Y1],[DirX,DirY]).
otherPlayer(1,2).
otherPlayer(2,1).
safe_index(X) :- integer(X), X >= 0, X < 6.

% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%h(State,Val)%%%%%%%%%%%%%%%%%%%%%%%%%
%% 
%% define h(State,Val). 
%   - given State, returns heuristic Val of that state
%   - larger values are good for Max, smaller values are good for Min
%   NOTE1. If State is terminal h should return its true value.
%   NOTE2. If State is not terminal h should be an estimate of
%          the value of state (see handout on ideas about
%          good heuristics.

h(State,0):-not(terminal(State)).
h(State,0):-terminal(State),tie(State).
h(State,100):-terminal(State),winner(State,2).
h(State,-100):-terminal(State),winner(State,1).
% h(State,0).

% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%lowerBound(B)%%%%%%%%%%%%%%%%%%%%%%%%%
%% 
%% define lowerBound(B).  
%   - returns a value B that is less than the actual or heuristic value
%     of all states.

lowerBound(-1000).



% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%upperBound(B)%%%%%%%%%%%%%%%%%%%%%%%%%
%% 
%% define upperBound(B). 
%   - returns a value B that is greater than the actual or heuristic value
%     of all states.
upperBound(1000).




% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                                       %
%                                                                       %
%                Given   UTILITIES                                      %
%                   do NOT change these!                                %
%                                                                       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% get(Board, Point, Element)
%    : get the contents of the board at position column X and row Y
% set(Board, NewBoard, [X, Y], Value):
%    : set Value at column X row Y in Board and bind resulting grid to NewBoard
%
% The origin of the board is in the upper left corner with an index of
% [0,0], the upper right hand corner has index [5,0], the lower left
% hand corner has index [0,5], the lower right hand corner has index
% [5,5] (on a 6x6 board).
%
% Example
% ?- initBoard(B), showState(B), get(B, [2,3], Value). 
%. . . . . . 
%. . . . . . 
%. . 1 2 . . 
%. . 2 1 . . 
%. . . . . . 
%. . . . . . 
%
%B = [['.', '.', '.', '.', '.', '.'], ['.', '.', '.', '.', '.', '.'], 
%     ['.', '.', 1, 2, '.', '.'], ['.', '.', 2, 1, '.'|...], 
%     ['.', '.', '.', '.'|...], ['.', '.', '.'|...]]
%Value = 2 
%Yes
%?- 
%
% Setting values on the board
% ?- initBoard(B),  showState(B),set(B, NB1, [2,4], 1),
%         set(NB1, NB2, [2,3], 1),  showState(NB2). 
%
% . . . . . . 
% . . . . . . 
% . . 1 2 . . 
% . . 2 1 . . 
% . . . . . . 
% . . . . . .
% 
% . . . . . . 
% . . . . . . 
% . . 1 2 . . 
% . . 1 1 . . 
% . . 1 . . . 
% . . . . . .
%
%B = [['.', '.', '.', '.', '.', '.'], ['.', '.', '.', '.', '.', '.'], ['.', '.', 
%1, 2, '.', '.'], ['.', '.', 2, 1, '.'|...], ['.', '.', '.', '.'|...], ['.', '.',
% '.'|...]]
%NB1 = [['.', '.', '.', '.', '.', '.'], ['.', '.', '.', '.', '.', '.'], ['.', '.'
%, 1, 2, '.', '.'], ['.', '.', 2, 1, '.'|...], ['.', '.', 1, '.'|...], ['.', '.
%', '.'|...]]
%NB2 = [['.', '.', '.', '.', '.', '.'], ['.', '.', '.', '.', '.', '.'], ['.', '.'
%, 1, 2, '.', '.'], ['.', '.', 1, 1, '.'|...], ['.', '.', 1, '.'|...], ['.', 
%'.', '.'|...]]

% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
% get(Board, Point, Element): get the value of the board at position
% column X and row Y (indexing starts at 0).
% Do not change get:

get( Board, [X, Y], Value) :- 
	nth0( Y, Board, ListY), 
	nth0( X, ListY, Value).

% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
% set( Board, NewBoard, [X, Y], Value): set the value of the board at position
% column X and row Y to Value (indexing starts at 0). Returns the new board as
% NewBoard. Do not change set:

set( [Row|RestRows], [NewRow|RestRows], [X, 0], Value) :-
    setInList(Row, NewRow, X, Value). 

set( [Row|RestRows], [Row|NewRestRows], [X, Y], Value) :-
    Y > 0, 
    Y1 is Y-1, 
    set( RestRows, NewRestRows, [X, Y1], Value). 

% DO NOT CHANGE THIS BLOCK OF COMMENTS.
%
% setInList( List, NewList, Index, Value): given helper to set. Do not
% change setInList:

setInList( [_|RestList], [Value|RestList], 0, Value). 

setInList( [Element|RestList], [Element|NewRestList], Index, Value) :- 
	Index > 0, 
	Index1 is Index-1, 
	setInList( RestList, NewRestList, Index1, Value). 
 
