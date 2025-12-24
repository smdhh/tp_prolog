% =====================================================
% PARTIE 1 - Les faits et les requêtes
% ==================================================

% couleur(Objet, Couleur) - définit la couleur d'un objet
couleur(pomme, rouge).
couleur(ballon, bleu).
couleur(citron, jaune).

% mange(Personne, Aliment) - définit ce que mange une personne
mange(romain, pomme).
mange(lea, citron).
mange(sarah, pomme).

% ---------------------------------------------------
% Exercice 1 - Requêtes
% -----------------------------------------------------
% 1. Qui est rouge ?
%    ?- couleur(X, rouge).
%
% 2. Qu'est-ce que mange Léa ?
%    ?- mange(lea, X).
%
% 3. Qui mange une pomme ?
%    ?- mange(X, pomme).
%
% 4. Quel objet est de couleur jaune ?
%    ?- couleur(X, jaune).

% =====================================================
% PARTIE 2 - Règles
% ====================================================

% aime(X, Y) - X aime Y si X mange Y
aime(X, Y) :- mange(X, Y).

% Nouveaux faits
couleur(carotte, orange).

mange(bob, carotte).
mange(claire, banane).

% type(Aliment, Type) - définit le type d'un aliment (fruit/legume)
type(pomme, fruit).
type(citron, fruit).
type(banane, fruit).
type(carotte, legume).

% Exercice 2 - Règles

% aime_fruit(Personne) - vrai si Personne mange un fruit
aime_fruit(Personne) :- 
    mange(Personne, Aliment), 
    type(Aliment, fruit).

% meme_couleur(X, Y) - vrai si X et Y ont la même couleur (X ≠ Y)
meme_couleur(X, Y) :- 
    couleur(X, C), 
    couleur(Y, C), 
    X \= Y.

% aiment_la_meme_chose(A, B) - vrai si A et B mangent la même chose (A ≠ B)
aiment_la_meme_chose(A, B) :- 
    mange(A, Chose), 
    mange(B, Chose), 
    A \= B.

% Requêtes pour tester :
%    ?- aime_fruit(romain).
%    ?- aime_fruit(bob).
%    ?- meme_couleur(pomme, X).
%    ?- aiment_la_meme_chose(romain, X).

% PARTIE 3 - Manipulation des listes
% Exercice 3 - Longueur d'une liste


% longueur(Liste, N) - N est le nombre d'éléments dans Liste
longueur([], 0).
longueur([_|T], N) :-
    longueur(T, N1),
    N is N1 + 1.

% Questions :
% 1. Explication du fonctionnement :
%    - Cas de base : une liste vide a une longueur de 0.
%    - Cas récursif : la longueur d'une liste [_|T] est égale à 1 + la longueur
%      de la queue T. On calcule récursivement la longueur du reste puis on ajoute 1.
%
% 2. Tests :
%    ?- longueur([a,b,c], N).      % N = 3
%    ?- longueur([], N).           % N = 0
%    ?- longueur([1,2,3,4,5], N).  % N = 5
%
% 3. Pourquoi _ dans la tête de la règle ?
%    Le _ (variable anonyme) est utilisé car on n'a pas besoin de la valeur
%    de la tête de liste pour calculer la longueur. On compte juste les éléments,
%    peu importe leur valeur.


% Exercice 4 - Somme d'une liste


% somme(Liste, S) - S est la somme des éléments de Liste
somme([], 0).
somme([H|T], Resultat) :-
    somme(T, SommeReste),
    Resultat is H + SommeReste.

% Tests :
%    ?- somme([1,2,3], S).    % S = 6
%    ?- somme([], S).         % S = 0


% PARTIE 4 - Relations familiales


% homme(X) - X est un homme
homme(pierre).
homme(luc).
homme(andre).

% femme(X) - X est une femme
femme(marie).
femme(sara).

% parent(P, E) - P est parent de E
parent(pierre, luc).
parent(marie, luc).
parent(andre, pierre).
parent(sara, marie).

% Exercice 5 - Règles
% pere(P, E) - P est le père de E (homme + parent)
pere(P, E) :- 
    homme(P), 
    parent(P, E).

% mere(M, E) - M est la mère de E (femme + parent)
mere(M, E) :- 
    femme(M), 
    parent(M, E).

% grand_parent(GP, E) - GP est grand-parent de E
grand_parent(GP, E) :- 
    parent(GP, P), 
    parent(P, E).

% ancetre(A, E) - A est ancêtre de E (récursif)
ancetre(A, E) :- parent(A, E).
ancetre(A, E) :- 
    parent(A, X), 
    ancetre(X, E).

% frere_ou_soeur(A, B) - A et B ont un parent commun (A ≠ B)
frere_ou_soeur(A, B) :- 
    parent(P, A), 
    parent(P, B), 
    A \= B.

% Exercice 6 - Vérifications
% 
% Tests :
%    ?- grand_parent(sara, luc).   % true (sara -> marie -> luc)
%    ?- ancetre(andre, luc).       % true (andre -> pierre -> luc)
%    ?- frere_ou_soeur(luc, X).    % false (luc n'a pas de frère/soeur)

% 
% PARTIE 5 - Petits problèmes logiques
% 

% 
% Exercice 7 - Membre d'une liste
% 

% membre(X, Liste) - vrai si X appartient à Liste
membre(X, [X|_]).
membre(X, [_|T]) :- membre(X, T).

% Tests :
%    ?- membre(3, [1,2,3]).    % true
%    ?- membre(X, [1,2,3]).    % X = 1 ; X = 2 ; X = 3

% 
% Exercice 8 - Maximum d'une liste
% 

% max_liste(Liste, Max) - Max est le plus grand élément de Liste
max_liste([X], X).
max_liste([H|T], Max) :-
    max_liste(T, MaxReste),
    (H > MaxReste -> Max = H ; Max = MaxReste).

% Tests :
%    ?- max_liste([1,5,3,2], M).    % M = 5
%    ?- max_liste([7], M).          % M = 7
%    ?- max_liste([1,2,3,4,5], M).  % M = 5
