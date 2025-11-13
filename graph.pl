vertex(a).
vertex(b).
vertex(c).
vertex(d).
vertex(e).
vertex(f).
vertex(g).
vertex(h).
vertex(i).

edge(a,b).
edge(a,d).
edge(b,d).
edge(d,e).
edge(e,c).
edge(e,f).
edge(c,a).
edge(d,f).

%edge(a,b).
%edge(a,c).
%edge(b,d).
%edge(b,e).
%edge(c,f).
%edge(c,g).
%edge(d,h).
%edge(d,i).
%edge(e,j).

successor(Node, R) :-
	findall(X0, edge(Node, X0), R).

selectFringe([H|Fringe],H,Fringe).

compareNodes(Node1,Node1).

addFringe(Fringe,NewItems,R):-
	append([NewItems,[epsilon]],R2),
	append([R2,Fringe], R),!.

%simple case
search(Node1,Node2,[Node1]) :-
	compareNodes(Node1,Node2),!.

search(Node1,Node2,Solution) :-
	doSearch(Node2,Path,[Node1], []),
	normalize(Path,Solution),!.

doSearch(Node2,[CurNode],Fringe,_) :-
	Fringe \= [],
	selectFringe(Fringe, CurNode, _),
	compareNodes(Node2, CurNode).

doSearch(Node2, [CurNode|Path],Fringe,Visited) :-
	Fringe \= [],
	selectFringe(Fringe, CurNode, NewFringe),
	CurNode=epsilon,
	doSearch(Node2,Path,NewFringe,Visited),!.

doSearch(Node2, [CurNode|Path],Fringe,Visited) :-
	Fringe \= [],
	selectFringe(Fringe, CurNode, NewFringe),
	\+ compareNodes(Node2, CurNode),
	\+ member(CurNode,Visited),
	successor(CurNode,NextNodes),
	filter(NextNodes,Visited,NextNodesF),
	
	NextNodesF\=[],
	addFringe(NewFringe,NextNodesF,UpdatedFringe),
	doSearch(Node2,Path,UpdatedFringe,[CurNode|Visited]).

doSearch(Node2,Path,Fringe,Visited) :-
	Fringe \= [],
	selectFringe(Fringe, CurNode, NewFringe),
	\+ compareNodes(Node2, CurNode),
	\+ member(CurNode,Visited),
	successor(CurNode,NextNodes),
	filter(NextNodes,Visited,NextNodesF),
	
	NextNodesF=[],
	doSearch(Node2,Path,NewFringe,[CurNode|Visited]).

filter([H|Col],Remove,[H|Result]) :-
	\+ member(H,Remove),
	filter(Col,Remove,Result), !.

filter([H|Col],Remove,Result) :-
	member(H,Remove),
	filter(Col,Remove,Result), !.

filter([],_,[]).

normalize(String,Normalized):-
	doNormalize(String,[],Normalized).

doNormalize([Next|String],Stack,Normalized):-
	Next\=epsilon,
	append([Stack,[Next]],R),
	doNormalize(String,R,Normalized),!.

doNormalize([Next|String],Stack,Normalized):-
	Next=epsilon,
	removeLast(Stack,NewStack),
	doNormalize(String,NewStack,Normalized),!.

doNormalize([],Stack,Stack).
	
removeLast([H|String],[H|Rest]):-
	removeLast(String, Rest),!.

removeLast([_|String],[]):-
	String=[],!.



%Base case