vertex(a).
vertex(b).
vertex(c).
vertex(d).
vertex(e).
vertex(f).
vertex(g).
vertex(h).
vertex(i).

%edge(a,b).
%edge(a,d).
%edge(b,d).
%edge(d,e).
%edge(e,c).
%edge(e,f).
%edge(c,a).
%edge(d,f).

edge(a,b).
edge(a,c).
edge(b,d).
edge(b,e).
edge(c,f).
edge(c,g).
edge(d,h).
edge(d,i).
edge(e,j).

%profiling
profilesearch(0).

profilesearch(N):-
	search(a,g,_R),
	N2 is N-1,
	profilesearch(N2).

%%problem specific
successor(Node, R) :-
	findall(X0, edge(Node, X0), R).

compareNodes(Node,Node).
