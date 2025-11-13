% Search in graph, using Breadth First

:- use_module(iterativeSearch).
:- use_module(depthFirst).

:- include('8puzzle.pl').

searchAndPrint(Origin,Target) :-
	set_prolog_stack(global, limit(2*10**9)),
	search(Origin,Target,Solution).
	%printAllNodes(Solution).

doBenchmark(Origin,Target):-
	set_prolog_stack(global, limit(2*10**9)),
	search(Origin,Target,Solution),
	length(Solution,N),
	write('Solution Length:'),write(N),nl.
	
searchAndPrint2(Origin,Target) :-
	set_prolog_stack(global, limit(2*10**9)),
	search(Origin,Target,Solution),
	printAllNodes(Solution).