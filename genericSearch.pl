%Generic algorithm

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
:- module(genericsearch, [search/3]).

search(Node1,Node1,[Node1]).

%Main case
search(Node1,Node2,FixedSolution) :-
	doSearch(Node2,FoundNode,[[Node1|[epsilon]]], []),
	buildSolution(FoundNode,Solution),
	reverse(Solution,FixedSolution),!.


%doSearch(target,finalNode,Fringe,Visited)

%recursive, nodes are equal, this is the solution!
doSearch(Node2,[CurNode|Parent],Fringe,_) :-
	selectFringe(Fringe, [CurNode|Parent], _),
	compareNodes(Node2, CurNode),
	write('Found target: '),write(CurNode),nl.

%same search as before, but with an already visited node.
doSearch(Node2,FinalNode,Fringe,Visited) :-
	Fringe \= [],
	selectFringe(Fringe, [CurNode|_], NewFringe),
	\+ compareNodes(Node2, CurNode),
	member(CurNode,Visited),
	
	%write('Skipping visited node.'),nl,
	!,
	doSearch(Node2,FinalNode,NewFringe,Visited),!.

%main recursive search
doSearch(Node2,FinalNode,Fringe,Visited) :-
	%select next ode from the fringe
	Fringe \= [],
	selectFringe(Fringe, [CurNode|Parent], NewFringe),
	
	%We have a node that is not the one we are looking for, and we havent visited
	\+ compareNodes(Node2, CurNode),
	\+ member(CurNode,Visited),
	
	%Get children nodes, and remove nodes we have already visited
	successor(CurNode,NextNodesF),
	%filter(NextNodes,Visited,NextNodesF),
	
	%make sure there are nodes following it
	NextNodesF\=[],
	
	%Add the current node as parent of the new nodes
	addParent(NextNodesF,[CurNode|Parent],NextNodesWithParent),
	
	%Add them to the fringe
	addFringe(NewFringe,NextNodesWithParent,UpdatedFringe),
	
	%debug
	%write('Expanded node: '),write(CurNode),nl,
	
	%Continue search with updated fringe
	!,
	doSearch(Node2,FinalNode,UpdatedFringe,[CurNode|Visited]),!.

%same search as before, but with empty successors
doSearch(Node2,FinalNode,Fringe,Visited) :-
	Fringe \= [],
	selectFringe(Fringe, [CurNode|_], NewFringe),
	\+ compareNodes(Node2, CurNode),
	\+ member(CurNode,Visited),
	successor(CurNode,NextNodesF),
	%filter(NextNodes,Visited,NextNodesF),
	
	NextNodesF=[],
	%write('Expanded leaf node: '),write(CurNode),nl,
	!,
	doSearch(Node2,FinalNode,NewFringe,[CurNode|Visited]).

%addParent: add the node as parent of the children
addParent([],_,[]).

addParent([Next|NextNodes],Parent,[[Next|[Parent]]|NextNodesWithParent]) :-
	addParent(NextNodes,Parent,NextNodesWithParent),!.

%filter: remove all items present in the second list from the first list
filter([],_,[]).

filter([H|Col],Remove,[H|Result]) :-
	\+ member(H,Remove),
	filter(Col,Remove,Result), !.

filter([H|Col],Remove,Result) :-
	member(H,Remove),
	filter(Col,Remove,Result), !.

%buildSolution(Node,Solution):Follow the solution backwards and build the path
buildSolution([Node|[epsilon]],[Node]).

buildSolution([Node|[Parent|[]]],[Node|Solution]) :-
	buildSolution(Parent,Solution),!.