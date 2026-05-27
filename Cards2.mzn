%% Modello: data l'istanza (Cards, N, M, D),

% Variabili: 
  % {V[p] | p in [1,N]} union
  % {C[p] | p in [1,N]} union
  % {H1, L1, H2}
  
% Assegnamento:
  % V[p] significa carta in pos 'p' ha valore 'V'
  % C[p] significa carta in pos 'p' ha index 'C'
  % H1, L1, H2 : significa le carte con i valori dei massimi / minimi locali vengono trovati nei posizioni H1, L1, H2

% Domini:
  % {D(C[p]) = [1, N] | p in [1, N]} union
  % {D(V[p]) = [1, M] | p in [1, N]} union
  % {D(H1) = [2, N-3], D(L1) = [3, N-2], D(H2) = [4, H-1]}

% Vincoli:
  % { ({V[p], V[p-1], H1}, p <= H1 -> V[p] > V[p-1]) | p in [2, N]} union
  % { ({V[p], V[p-1], H1, L1}, (p > H1 && p <= L1-> V[p] < V[p-1]) | p in [2, N]} union
  % { ({V[p], V[p-1], L1, H2}, (p > L1 && p <= H2-> V[p] > V[p-1]) | p in [2, N]} union
  % { ({V[p], V[p-1], H2}, (p > H2 -> V[p] < V[p-1]) | p in [2, N]} union
  % { ({H1, L1}, H1 < L1), ({L1, H2}, L1 < H2),
  %   ({H1, H2}, H2 - H1 = D),
  %   ({C[p] | p in [1, N}, allDifferent(C[p])
  % }
  
  
%% Codificazione:

int: N;
int: M;
int: D;
array [1..N] of 1..M : cards;

% Variabili

var 2..(N-3): H1;
var 3..(N-2): L1;
var 4..(N-1): H2;
array [1..N] of var 1..M : V;
array [1..N] of var 1..N : C;

 % Vincoli 
 
include "globals.mzn";
constraint H1 < L1;
constraint L1 < H2;
constraint H2 - H1 = D;

constraint forall (k in 2..N) ((k <= H1) -> (V[k-1] < V[k]));
constraint forall (k in 2..N) ((k > H1 /\ k <= L1) -> (V[k-1] > V[k]));
constraint forall (k in 2..N) ((k > L1 /\ k <= H2) -> (V[k-1] < V[k]));
constraint forall (k in 2..N) ((k > H2) ->  (V[k-1] > V[k]));

constraint forall (j in 1..N) (V[j]=cards[C[j]]);
constraint all_different (C);



  
