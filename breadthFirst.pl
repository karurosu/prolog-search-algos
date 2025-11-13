:- module(breadthFirst,[selectFringe/3, addFringe/3]).
% Depth first search
selectFringe([H|Fringe],H,Fringe).

addFringe(Fringe,NewItems,R):-
	append([Fringe,NewItems],R),!.