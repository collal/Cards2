%% Modello: data l'istanza (Cards, N, M, D),

% Variabili: {V_j | 1<=j<=N}, i valori della sequenza finale
  % {C_j | 1<=j<=N}, dove j denota l'indice della sequenza finale e C_j rappresenta la carte da cui V_j ha preso un valore (cioè la carte all'indice C_j nella sequenza originale, dove         cards[C_j] restituisce il valore di questa carta.)
  % H1, L1, H2, gli indici per i massimi locali (H1, H2) e il minimo locale (L1)
% Domini: ∀j, V_j ∈ [1,M]
%           H1, L1, H2 ∈ [2,N-1] (per sequenze crescenti e decrescenti non-triviali)
% Vincoli: 
  % H1 < L1 < H2
  % H2 - H1 = D
  % ∀ 1  <= k < H1, V_k < V_(k+1)
  % ∀ H1 <= k < L1, V_k > V_(k+1)
  % ∀ L1 <= k < H2, V_k < V_(k+1)
  % ∀ H2 <= k <  N, V_k > V_(k+1)
  % ∀ V_j, V_j = cards(C(j))
  % allDiff(C)
  
  
%% Istanza

% Variabili: {V_j | 1<=j<=7}, i valori della sequenza finale
  % {C_j | 1<=j<=7},
  % H1, L1, H2
% Domini: ∀j, V_j ∈ [1,4]
%           H1, L1, H2 ∈ [2,6] (per sequenze crescenti e decrescenti non-triviali)
% Vincoli: 
  % H1 < L1 < H2
  % H2 - H1 = 4
  % ∀ 1  <= k < H1, V_k < V_(k+1)
  % ∀ H1 <= k < L1, V_k > V_(k+1)
  % ∀ L1 <= k < H2, V_k < V_(k+1)
  % ∀ H2 <= k <  N, V_k > V_(k+1)
  % ∀ V_j, V_j = cards(C(j))
  % allDiff(C)
  
  
%% Codificazione:

int: N;
int: M;
int: D;
array [1..N] of 1..M : cards;

% Variabili

var 2..(N-1): H1;
var 2..(N-1): L1;
var 2..(N-1): H2;
array [1..N] of var 1..M : V;
array [1..N] of var 1..N : C;

 % Vincoli 
 
include "globals.mzn";
constraint H1 < L1;
constraint L1 < H2;
constraint H2 - H1 = D;

constraint forall (k in 1..(H1-1)) (V[k] < V[k+1]);
constraint forall (k in H1..(L1-1)) (V[k] > V[k+1]);
constraint forall (k in L1..(H2-1)) (V[k] < V[k+1]);
constraint forall (k in H2..(N-1)) (V[k] > V[k+1]);

constraint forall (j in 1..N) (V[j]=cards[C[j]]);
constraint all_different (C);



  
