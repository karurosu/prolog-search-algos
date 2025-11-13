%Iterative search algorithm
%Cap max depth at a number

% Requires definition of:

% Algorithm:
%  selectFringe([H|Fringe],H,Fringe) -> select next node from fringe
%  addFringe(Fringe,NewItems,R) -> Add a node to the fringe

% Problem specific
%  successor(Node, R) -> return a list of successor nodes
%  compareNodes(Node,Node) -> Compare 2 nodes

% Main rule:
%  search(Origin,Target,Solution)

%trivial case, both nodes are the same
:- module(iterativeSearch, [search/3]).

search(Node1,Node1,[Node1]).

%Main case
search(Node1,Node2,FixedSolution) :-
	doSearch(Node2,FoundNode,[[Node1|[epsilon,0]]], [], 25),
	buildSolution(FoundNode,Solution),
	reverse(Solution,FixedSolution),!.


%doSearch(target,finalNode,Fringe,Visited)

%recursive, nodes are equal, this is the solution!
doSearch(Node2,[CurNode|Parent],Fringe,_,_) :-
	selectFringe(Fringe, [CurNode|Parent], _),
	compareNodes(Node2, CurNode),
	write('Found target: '),write(CurNode),nl.

doSearch(_,_,[],_,_) :-
	write('Empty Fringe!'),nl.

%same search as before, but with an already visited node.
doSearch(Node2,FinalNode,Fringe,Visited,Maxlvl) :-
	selectFringe(Fringe, [CurNode|_], NewFringe),
	member(CurNode,Visited),
	
	%write('Skipping visited node.'),nl,
	!,
	doSearch(Node2,FinalNode,NewFringe,Visited,Maxlvl),!.

%recursive, node is beyond scope
doSearch(Node2,FinalNode,Fringe,Visited,Maxlvl) :-
	Fringe \= [],
	selectFringe(Fringe, [_|[_,Level]], NewFringe),
	Level>Maxlvl,
	%write('Beyond scope.'),nl,
	!,
	doSearch(Node2,FinalNode,NewFringe,Visited,Maxlvl),!.

%same search as before, but with empty successors
doSearch(Node2,FinalNode,Fringe,Visited,Maxlvl) :-
	selectFringe(Fringe, [CurNode|_], NewFringe),
	successor(CurNode,NextNodesF),
	%filter(NextNodes,Visited,NextNodesF),
	
	NextNodesF=[],
	%write('Expanded leaf node: '),write(CurNode),nl,
	!,
	doSearch(Node2,FinalNode,NewFringe,[CurNode|Visited],Maxlvl).

%main recursive search
doSearch(Node2,FinalNode,Fringe,Visited,Maxlvl) :-
	%select next ode from the fringe
	selectFringe(Fringe, [CurNode|[Parent,Level]], NewFringe),
	
	%Get children nodes, and remove nodes we have already visited
	successor(CurNode,NextNodesF),
	%filter(NextNodes,Visited,NextNodesF),
	
	%make sure there are nodes following it
	
	%Add the current node as parent of the new nodes
	addParent(NextNodesF,[CurNode|[Parent,Level]],NextNodesWithParent),
	Nlvl is Level + 1,
	%write(Nlvl),nl,
	setLevel(NextNodesWithParent, Nlvl, NextNodesWithParentAndLevel),
	
	%Add them to the fringe
	addFringe(NewFringe,NextNodesWithParentAndLevel,UpdatedFringe),
	
	%debug
	%write('Expanded node: '),write(CurNode),nl,
	
	%Continue search with updated fringe
	!,
	doSearch(Node2,FinalNode,UpdatedFringe,[CurNode|Visited],Maxlvl),!.



%addParent: add the node as parent of the children
addParent([],_,[]).

addParent([Next|NextNodes],Parent,[[Next|[Parent]]|NextNodesWithParent]) :-
	addParent(NextNodes,Parent,NextNodesWithParent),!.

%setLevel: set the level to all nodes in the list
setLevel([],_,[]).

setLevel([[Next,Parent]|NextNodes],Level,[[Next,Parent,Level]|NextNodesWithLevel]) :-
	setLevel(NextNodes,Level,NextNodesWithLevel),!.

%filter: remove all items present in the second list from the first list
filter([],_,[]).

filter([H|Col],Remove,[H|Result]) :-
	\+ member(H,Remove),
	filter(Col,Remove,Result), !.

filter([H|Col],Remove,Result) :-
	member(H,Remove),
	filter(Col,Remove,Result), !.

%buildSolution(Node,Solution):Follow the solution backwards and build the path
buildSolution([Node|[epsilon,_]],[Node]).

buildSolution([Node|[Parent|[_]]],[Node|Solution]) :-
	buildSolution(Parent,Solution),!.