%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Valid moves from  [0,B,C]                    %%
%%                   [D,E,F]                    %%
%%                   [G,H,I]                    %%
%%                                              %%

%%  
%%  [0,B,C]     [D,B,C]
%%  [D,E,F]  -> [0,E,F] space moves down
%%  [G,H,I]     [G,H,I]
%%
move([0,B,C,D,E,F,G,H,I],[D,B,C,0,E,F,G,H,I]).

%%                                              
%%  [0,B,C]    [B,0,C]                          
%%  [D,E,F] -> [D,E,F]  space moves right       
%%  [G,H,I]    [G,H,I]                          
%%                                              
move([0,B,C,D,E,F,G,H,I],[B,0,C,D,E,F,G,H,I]).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Valid moves from  [A,0,C]                    %%
%%                   [D,E,F]                    %%
%%                   [G,H,I]                    %%
%%                                              %%

%%  
%%  [A,0,C]     [A,E,C]
%%  [D,E,F]  -> [D,0,F] space moves down
%%  [G,H,I]     [G,H,I]
%%
move([A,0,C,D,E,F,G,H,I],[A,E,C,D,0,F,G,H,I]).

%%  
%%  [A,0,C]     [A,C,0]
%%  [D,E,F]  -> [D,E,F] space moves right
%%  [G,H,I]     [G,H,I]
%%
move([A,0,C,D,E,F,G,H,I],[A,C,0,D,E,F,G,H,I]).

%%  
%%  [A,0,C]     [0,A,C]
%%  [D,E,F]  -> [D,E,F] space moves left
%%  [G,H,I]     [G,H,I]
%%
move([A,0,C,D,E,F,G,H,I],[0,A,C,D,E,F,G,H,I]).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Valid moves from  [A,B,0]                    %%
%%                   [D,E,F]                    %%
%%                   [G,H,I]                    %%
%%                                              %%

%%  
%%  [A,B,0]     [A,0,B]
%%  [D,E,F]  -> [D,E,F] space moves left
%%  [G,H,I]     [G,H,I]
%%
move([A,B,0,D,E,F,G,H,I],[A,0,B,D,E,F,G,H,I]).

%%  
%%  [A,B,0]     [A,B,F]
%%  [D,E,F]  -> [D,E,0] space moves down
%%  [G,H,I]     [G,H,I]
%%
move([A,B,0,D,E,F,G,H,I],[A,B,F,D,E,0,G,H,I]).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Valid moves from  [A,B,C]                    %%
%%                   [0,E,F]                    %%
%%                   [G,H,I]                    %%
%%                                              %%

%%  
%%  [A,B,C]     [A,B,C]
%%  [0,E,F]  -> [E,0,F] space moves right
%%  [G,H,I]     [G,H,I]
%%
move([A,B,C,0,E,F,G,H,I],[A,B,C,E,0,F,G,H,I]).

%%  
%%  [A,B,C]     [A,B,C]
%%  [0,E,F]  -> [G,E,F] space moves down
%%  [G,H,I]     [0,H,I]
%%
move([A,B,C,0,E,F,G,H,I],[A,B,C,G,E,F,0,H,I]).

%%  
%%  [A,B,C     [0,B,C]
%%  [0,E,F  -> [A,E,F] space moves up
%%  [G,H,I     [G,H,I]
%%
move([A,B,C,0,E,F,G,H,I],[0,B,C,A,E,F,G,H,I]).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Valid moves from  [A,B,C]                    %%
%%                   [D,0,F]                    %%
%%                   [G,H,I]                    %%
%%                                              %%

%%  
%%  [A,B,C]     [A,0,C]
%%  [D,0,F]  -> [D,B,F] space moves up
%%  [G,H,I]     [G,H,I]
%%
move([A,B,C,D,0,F,G,H,I],[A,0,C,D,B,F,G,H,I]).

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,0,F]  -> [0,D,F] space moves left
%%  [G,H,I]     [G,H,I]
%%
move([A,B,C,D,0,F,G,H,I],[A,B,C,0,D,F,G,H,I]).

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,0,F]  -> [D,F,0] space moves right
%%  [G,H,I]     [G,H,I]
%%
move([A,B,C,D,0,F,G,H,I],[A,B,C,D,F,0,G,H,I]).

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,0,F]  -> [D,H,F] space moves down
%%  [G,H,I]     [G,0,I]
%%
move([A,B,C,D,0,F,G,H,I],[A,B,C,D,H,F,G,0,I]).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Valid moves from  [A,B,C]                    %%
%%                   [D,E,0]                    %%
%%                   [G,H,I]                    %%
%%                                              %%

%%  
%%  [A,B,C]     [A,B,0]
%%  [D,E,0]  -> [D,E,C] space moves up
%%  [G,H,I]     [G,H,I]
%%
move([A,B,C,D,E,0,G,H,I],[A,B,0,D,E,C,G,H,I]).

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,E,0]  -> [D,0,E] space moves left
%%  [G,H,I]     [G,H,I]
%%
move([A,B,C,D,E,0,G,H,I],[A,B,C,D,0,E,G,H,I]).

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,E,0]  -> [D,E,I] space moves down
%%  [G,H,I]     [G,H,0]
%%
move([A,B,C,D,E,0,G,H,I],[A,B,C,D,E,I,G,H,0]).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Valid moves from  [A,B,C]                    %%
%%                   [D,E,F]                    %%
%%                   [0,H,I]                    %%
%%                                              %%

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,E,F]  -> [0,E,F] space moves up
%%  [0,H,I]     [D,H,I]
%%
move([A,B,C,D,E,F,0,H,I],[A,B,C,0,E,F,D,H,I]).

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,E,F]  -> [D,E,F] space moves right
%%  [0,H,I]     [H,0,I]
%%
move([A,B,C,D,E,F,0,H,I],[A,B,C,D,E,F,H,0,I]).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Valid moves from  [A,B,C]                    %%
%%                   [D,E,F]                    %%
%%                   [G,0,I]                    %%
%%                                              %%

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,E,F]  -> [D,0,F] space moves up
%%  [G,0,I]     [G,E,I]
%%
move([A,B,C,D,E,F,G,0,I],[A,B,C,D,0,F,G,E,I]).

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,E,F]  -> [D,E,F] space moves left
%%  [G,0,I]     [0,G,I]
%%
move([A,B,C,D,E,F,G,0,I],[A,B,C,D,E,F,0,G,I]).

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,E,F]  -> [D,E,F] space moves right
%%  [G,0,I]     [G,I,0]
%%
move([A,B,C,D,E,F,G,0,I],[A,B,C,D,E,F,G,I,0]).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Valid moves from  [A,B,C]                    %%
%%                   [D,E,F]                    %%
%%                   [G,H,0]                    %%
%%                                              %%

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,E,F]  -> [D,E,0] space moves up
%%  [G,H,0]     [G,H,F]
%%
move([A,B,C,D,E,F,G,H,0],[A,B,C,D,E,0,G,H,F]).

%%  
%%  [A,B,C]     [A,B,C]
%%  [D,E,F]  -> [D,E,F] space moves left
%%  [G,H,0]     [G,0,H]
%%
move([A,B,C,D,E,F,G,H,0],[A,B,C,D,E,F,G,0,H]).

printMove([A,B,C,D,E,F,G,H,I],[J,K,L,M,N,O,P,Q,R]):-
           write('['),write(A),write(','),write(B),write(','),write(C),write(']      ['),write(J),write(','),write(K),write(','),write(L),write(']'), nl,
           write('['),write(D),write(','),write(E),write(','),write(F),write('] ---> ['),write(M),write(','),write(N),write(','),write(O),write(']'), nl,
           write('['),write(G),write(','),write(H),write(','),write(I),write(']      ['),write(P),write(','),write(Q),write(','),write(R),write(']'), nl,nl.

printNode([A,B,C,D,E,F,G,H,I]):-
           write('['),write(A),write(','),write(B),write(','),write(C),write(']'),nl,
           write('['),write(D),write(','),write(E),write(','),write(F),write(']'),nl,
           write('['),write(G),write(','),write(H),write(','),write(I),write(']'),nl,nl.

printAllNodes([]).

printAllNodes([H | Tail]):-
      printNode(H),
      printAllNodes(Tail).


printPossibleMoves(_,[]).

printPossibleMoves(CurrentNode, [H | Tail]):-
      printMove(CurrentNode,H),
      printPossibleMoves(CurrentNode, Tail).

successor(CurrentNode, NextMoves):-
      findall(X0, move(CurrentNode, X0), NextMoves).
      %printPossibleMoves(CurrentNode,NextMoves).

compareNodes(Node,Node).
