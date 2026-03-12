% lp24 - ist1113868 - projecto 
:- use_module(library(clpfd)). % para poder usar transpose/2
:- set_prolog_flag(answer_write_options,[max_depth(0)]). % ver listas completas
:- [puzzles]. % Ficheiro dado. A avaliação terá mais puzzles.
:- [codigoAuxiliar]. % Ficheiro dado. Não alterar.
% Atenção: não deves copiar nunca os puzzles para o teu ficheiro de código
% Não remover nem modificar as linhas anteriores. Obrigado.
% Segue-se o código
%%%%%%%%%%%%

% A função visualiza/1 retorna cada elemento de uma lista numa nova linha.
visualiza([]) :- !. % Caso base: se a lista estiver vazia, não faz nada e termina.
visualiza([H|T]) :-
    write(H), nl, % Imprime o primeiro elemento da lista seguido de uma nova linha.
    visualiza(T). % Chama recursivamente a função para o restante da lista.




% A função visualizaLinha/1 retorna cada elemento de uma lista com seu índice.
visualizaLinha(Lista) :-
    visualizaLinha(Lista, 1). % Chama a função auxiliar visualizaLinha/2 com o índice inicial 1.
% Caso base: Se a lista estiver vazia, não faz nada e termina.
visualizaLinha([], _) :- !.
% Caso recursivo: Retorna o elemento atual da lista com seu índice e chama recursivamente a função para o restante da lista.
visualizaLinha([H|T], N) :-
    format('~q: ~w', [N, H]), nl, % Retorna o índice e o elemento atual.
    N1 is N + 1, % Incrementa o índice.
    visualizaLinha(T, N1). % Chama recursivamente a função para o restante da lista com o novo índice.




% A função insereObjecto/3 insere um objeto em uma posição específica do tabuleiro.
insereObjecto((L, _), _, _) :- % Caso base: Se a linha for menor que 1, o objetivo falha.
    L < 1, !.
% Caso base: Se a linha for maior que o número de linhas do tabuleiro, o objetivo falha.
insereObjecto((L, _), Tabuleiro, _) :-
    length(Tabuleiro, NumL),
    (L > NumL ; L < 1), !.
% Caso base: Se a coluna C for maior que o número de colunas da linha, o objetivo falha.
insereObjecto((L, C), Tabuleiro, _) :-
    nth1(L, Tabuleiro, Linha),
    length(Linha, NumC),
    (C > NumC ; C < 1), !.
% Caso recursivo: Insere o objeto na primeira linha do tabuleiro.
insereObjecto((1, C), [H|_], Obj) :-
    insereObjectoAux(C, H, Obj), !.
% Caso recursivo: Insere o objeto na linha inserida do tabuleiro.
insereObjecto((L, C), [_|T], Obj) :-
    L > 1,
    L1 is L-1,
    insereObjecto((L1, C), T, Obj).
% A função insereObjectoAux/3 insere um objeto em uma posição específica de uma linha.
% Caso recursivo: Insere o objeto na coluna inserida da linha.
insereObjectoAux(C, [_|T], Obj) :-
    C > 1,
    C1 is C-1,
    insereObjectoAux(C1, T, Obj).
% Caso base: Se a coluna for a primeira, insere o objeto na posição.
insereObjectoAux(1, [H|_], Obj) :-
    var(H), !,
    H = Obj.
% Caso de falha: Se o objetivo falhar, a mesma termina.
insereObjectoAux(_, _, _) :- !.




% insereVariosObjectos/3 insere múltiplos objetos em um tabuleiro em posições específicas.
% Caso base: Se não há coordenadas nem objetos para inserir, a função termina.
insereVariosObjectos([], _, []).
% Caso recursivo: Insere a head R na posição H do tabuleiro e continua com o restante das coordenadas e objetos.
insereVariosObjectos([H|T], Tabuleiro, [R|F]) :-
    insereObjecto(H, Tabuleiro, R),
    insereVariosObjectos(T, Tabuleiro, F), !.
% Caso de falha: Se há coordenadas mas não há objetos correspondentes, o objetivo falha.
insereVariosObjectos([_|_], _, []) :- 
    fail.
% Caso de falha: Se não há coordenadas mas há objetos restantes, o objetivo falha.
insereVariosObjectos([], _, [_|_]) :- 
    fail.




% A função inserePontosVolta/2 insere pontos ao redor de uma coordenada específica do tabuleiro.
inserePontosVolta(Tabuleiro, (L, C)) :-
    % Define as coordenadas adjacentes à coordenada (L, C).
    L1 is L - 1,
    L2 is L + 1,
    C1 is C - 1,
    C2 is C + 1,
    % Insere pontos nas posições adjacentes.
    insereObjecto((L, C1), Tabuleiro, p), % Esquerda
    insereObjecto((L, C2), Tabuleiro, p), % Direita
    insereObjecto((L1, C), Tabuleiro, p), % Acima
    insereObjecto((L1, C1), Tabuleiro, p), % Diagonal superior esquerda
    insereObjecto((L1, C2), Tabuleiro, p), % Diagonal superior direita
    insereObjecto((L2, C), Tabuleiro, p), % Abaixo
    insereObjecto((L2, C1), Tabuleiro, p), % Diagonal inferior esquerda
    insereObjecto((L2, C2), Tabuleiro, p). % Diagonal inferior direita




% A função inserePontos/2 insere pontos em todas as coordenadas fornecidas.
% Caso base: Se a lista de coordenadas estiver vazia, a função termina.
inserePontos(_, []).
% Caso recursivo: Insere um ponto na coordenada (L, C) se a posição estiver vazia.
inserePontos(Tabuleiro, [(L, C)|T]) :-
    nth1(L, Tabuleiro, Linha), % Obtém a linha L do tabuleiro.
    nth1(C, Linha, Obj), % Obtém o objeto na coluna C da linha L.
    var(Obj), % Verifica se a posição está vazia, neste caso, se é uma variável.
    insereObjecto((L, C), Tabuleiro, p), % Insere um ponto na posição (L, C) caso esteja vazia.
    inserePontos(Tabuleiro, T), !. % Chama recursivamente a função para o restante das coordenadas.
% Caso de falha: Se a posição não estiver vazia, continua com o restante das coordenadas.
inserePontos(Tabuleiro, [_|T]) :-
    inserePontos(Tabuleiro, T).




% A função objectosEmCoordenadas/3 obtém os objetos em coordenadas específicas do tabuleiro.
% Caso base: Se a lista de coordenadas estiver vazia, a lista de objetos também será vazia.
objectosEmCoordenadas([], _, []).
% Caso recursivo: Obtém o objeto na coordenada (L, C) e continua com o restante das coordenadas.
objectosEmCoordenadas([(L, C)|T], Tabuleiro, [Obj|Objs]) :-
    obtemObjeto((L, C), Tabuleiro, Obj), % Obtém o objeto na coordenada (L, C).
    objectosEmCoordenadas(T, Tabuleiro, Objs). % Chama recursivamente a função para o restante das coordenadas.
% A função auxiliar obtemObjeto1/3 obtém o objeto em uma coordenada específica do tabuleiro.
obtemObjeto((L, C), Tabuleiro, Obj) :-
    nth1(L, Tabuleiro, Linha), % Obtém a linha L do tabuleiro.
    nth1(C, Linha, Obj), !. % Obtém o objeto na coluna C da linha L.




% A função coordObjectos/5 obtém as coordenadas de objetos específicos no tabuleiro e a sua quantidade.
% Caso base: Se a lista de coordenadas estiver vazia, a lista de objetos também será vazia e o contador será zero.
coordObjectos(_, _, [], [], 0) :- !.
% Caso recursivo: Se o objeto na coordenada (L, C) é uma variável e corresponde ao objeto procurado, adiciona a coordenada à lista.
coordObjectos(Obj, Tabuleiro, [(L, C)|T], [(L, C)|F], N) :-
    var(Obj), % Verifica se o objeto procurado é uma variável.
    nth1(L, Tabuleiro, Linha), % Obtém a linha L do tabuleiro.
    nth1(C, Linha, Coisa), % Obtém o objeto na coluna C da linha L.
    var(Coisa), !, % Verifica se o objeto na coordenada é uma variável.
    coordObjectos(Obj, Tabuleiro, T, F, N1), % Chama recursivamente a função para o restante das coordenadas.
    N is N1 + 1. % Incrementa o contador.
% Caso recursivo: Se o objeto na coordenada (L, C) corresponde ao objeto procurado, adiciona a coordenada à lista.
coordObjectos(Obj, Tabuleiro, [(L, C)|T], [(L, C)|F], N) :-
    nth1(L, Tabuleiro, Linha), % Obtém a linha L do tabuleiro.
    nth1(C, Linha, Coisa), % Obtém o objeto na coluna C da linha L.
    Coisa == Obj, !, % Verifica se o objeto na coordenada é igual ao objeto procurado.
    coordObjectos(Obj, Tabuleiro, T, F, N1), % Chama recursivamente a função para o restante das coordenadas.
    N is N1 + 1. % Incrementa o contador.
% Caso recursivo: Se o objeto na coordenada (L, C) não corresponde ao objeto procurado, continua com o restante das coordenadas.
coordObjectos(Obj, Tabuleiro, [_|T], F, N) :-
    coordObjectos(Obj, Tabuleiro, T, F, N). % Chama recursivamente a função para o restante das coordenadas.




% A função coordenadasVars/2 obtém as coordenadas de todas as variáveis no tabuleiro.
coordenadasVars(Tabuleiro, ListaVars) :-
    % Encontra todas as coordenadas (L, C) onde há variáveis no tabuleiro.
    findall((L, C), 
            (nth1(L, Tabuleiro, Linha), % Obtém a linha L do tabuleiro.
             nth1(C, Linha, Var), % Obtém o objeto na coluna C da linha L.
             var(Var)), % Verifica se o objeto é uma variável.
            ListaVarsNaoOrdenada), % Armazena as coordenadas não ordenadas.
    % Ordena a lista de coordenadas para garantir que não haja duplicadas.
    sort(ListaVarsNaoOrdenada, ListaVars).




% A função fechaListaCoordenadas/2 fecha uma lista de coordenadas no tabuleiro.
% Caso h1:
fechaListaCoordenadas(Tab, ListaCoord) :-
    coordObjectos(e, Tab, ListaCoord, _, Ce), % Obtém a quantidade de estrelas nas coordenadas.
    Ce =:= 2, % Verifica se há exatamente 2 estrelas.
    inserePontos(Tab, ListaCoord), !. % Insere pontos nas coordenadas.
% Caso h2:
fechaListaCoordenadas(Tab, ListaCoord) :-
    coordObjectos(e, Tab, ListaCoord, _, Ce), % Obtém a quantidade de estrelas nas coordenadas.
    coordObjectos(_, Tab, ListaCoord, [H|_], Cv), % Obtém a quantidade de variáveis nas coordenadas.
    Cv =:= 1, % Verifica se há exatamente 1 variável.
    Ce =:= 1, % Verifica se há exatamente 1 estrela.
    insereObjecto(H, Tab, e), % Insere uma estrela na variável.
    inserePontosVolta(Tab, H), !. % Insere pontos ao redor da nova estrela.
% Caso h3:
fechaListaCoordenadas(Tab, ListaCoord) :-
    coordObjectos(e, Tab, ListaCoord, _, Ce), % Obtém a quantidade de estrelas nas coordenadas.
    coordObjectos(_, Tab, ListaCoord, LCO, Cv), % Obtém a quantodade de variáveis nas coordenadas.
    Ce =:= 0, % Verifica se não há estrelas.
    Cv =:= 2, % Verifica se há exatamente 2 variáveis.
    insereVariosObjectos(LCO, Tab, [e, e]), % Insere estrelas nas variáveis.
    inserePontosVolta(Tab, LCO), !. % Insere pontos ao redor das novas estrelas.
% Caso de falha: Se nenhum dos casos anteriores for satisfeito, a função termina sem falhar.
fechaListaCoordenadas(_, _) :- !.



% A função fecha/2 fecha todas as listas de coordenadas fornecidas no tabuleiro.
% Caso base: Se a lista de coordenadas estiver vazia, a função termina.
fecha(_, []) :- !.
% Caso recursivo: Fecha a lista de coordenadas H (head) no tabuleiro e continua com o restante das listas de coordenadas.
fecha(Tabuleiro, [H|T]) :-
    fechaListaCoordenadas(Tabuleiro, H), !, % Fecha a lista de coordenadas H.
    fecha(Tabuleiro, T). % Chama recursivamente a função para o restante das listas de coordenadas.




% A função auxiliar ajustaListas/3 obtém a lista de coordenadas seguidas através do ListaCoords e da lista com as variáveis de ListaCoords.
% Caso base: Se a primeira lista estiver vazia, a lista corrigida também será vazia.
ajustaListas([], _, []). 
% Caso base: Se a segunda lista estiver vazia, a lista corrigida também será vazia.
ajustaListas(_, [], []). 
% Caso recursivo: Se as coordenadas (L1, C1) e (L2, C2) não correspondem, continua ajustando a primeira lista com a segunda lista.
ajustaListas([(L1, C1)|T1], [(L2, C2)|T2], ListaCorrigida) :- 
    (L1 \= L2; C1 \= C2), !, 
    ajustaListas(T1, [(L2, C2)|T2], ListaCorrigida). 
% Caso recursivo: Se as coordenadas (L1, C1) de ambas as listas correspondem, adiciona a coordenada à lista corrigida e continua para as restantes coordenadas.
ajustaListas([(L1, C1)|T1], [(L1, C1)|T2], [(L1, C1)|ListaCorrigida]) :- 
    coordenadasIguais(T1, T2, ListaCorrigida).

% A função auxiliar coordenadasIguais/3 verifica se a lista de variáveis seguidas é igual à lista das variáveis de ListaCoords.
% Caso base: Se a primeira lista estiver vazia, a lista corrigida também será vazia.
coordenadasIguais([], _, []). 
% Caso base: Se a segunda lista estiver vazia, a lista corrigida também será vazia.
coordenadasIguais(_, [], []). 
% Caso recursivo: Se as coordenadas (L1, C1) e (L2, C2) correspondem, adiciona a coordenada à lista corrigida e continua para as restantes coordenadas.
coordenadasIguais([(L1, C1)|T1], [(L2, C2)|T2], [(L1, C1)|ListaCorrigida]) :- 
    L1 =:= L2, C1 =:= C2, !, 
    coordenadasIguais(T1, T2, ListaCorrigida). 
% Caso recursivo: Se as coordenadas não correspondem, a lista corrigida será vazia.
coordenadasIguais(_, _, []).




% A função encontraSequencia/4 encontra uma sequência de variábeis seguidas no tabuleiro.
encontraSequencia(Tabuleiro, N, ListaCoord, Seq) :-
    coordObjectos(e, Tabuleiro, ListaCoord, _, C), % Obtém a quantidade de estrelas nas coordenadas fornecidas.
    coordObjectos(_, Tabuleiro, ListaCoord, LCO, _), % Obtém a lista de coordenadas de variáveis no tabuleiro.
    ajustaListas(ListaCoord, LCO, Lista),% Ajusta as listas de coordenadas para remover coordenadas que não correspondam.
    C =:= 0, % Verifica que não há estrelas nas coordenadas fornecidas.
    Lista == LCO, % Verifica que a lista ajustada é igual à lista de coordenadas de variáveis.
    length(Lista, N), !, % Verifica se o comprimento da lista ajustada é igual a N.
    Seq = Lista. % Atribui a lista ajustada a Seq.




% A função aplicaPadraoI/2 aplica o padrão I no tabuleiro em uma sequência de coordenadas fornecidas.
aplicaPadraoI(Tabuleiro, [(L1, C1), (_, _), (L3, C3)]) :-
    % Insere uma estrela na primeira coordenada da sequência.
    insereObjecto((L1, C1), Tabuleiro, e), !,
    % Insere uma estrela na terceira coordenada da sequência.
    insereObjecto((L3, C3), Tabuleiro, e), !,
    % Insere pontos ao redor da primeira coordenada da sequência.
    inserePontosVolta(Tabuleiro, (L1, C1)), !,
    % Insere pontos ao redor da terceira coordenada da sequência.
    inserePontosVolta(Tabuleiro, (L3, C3)), !.




% A função aplicaPadroes/2 aplica padrões no tabuleiro em uma lista de coordenadas fornecidas.
% Caso base: Se a lista de coordenadas estiver vazia, a função termina.
aplicaPadroes(_, []) :- !.
% Caso recursivo: Se a Head da lista tiver 3 coordenadas, aplica a função aplicaPadraoI.
aplicaPadroes(Tabuleiro, [H|T]) :-
    encontraSequencia(Tabuleiro, 3, H, Seq),
    aplicaPadraoI(Tabuleiro, Seq), % Aplica a função aplicaPadraoI na sequência.
    aplicaPadroes(Tabuleiro, T). % Chama recursivamente a função para o restante das sequências.
% Caso recursivo: Se a Head da lista tiver 4 coordenadas, aplica a função aplicaPadraoT.
aplicaPadroes(Tabuleiro, [H|T]) :-
    encontraSequencia(Tabuleiro, 4, H, Seq),
    aplicaPadraoT(Tabuleiro, Seq), % Aplica a função aplicaPadraoT na sequência.
    aplicaPadroes(Tabuleiro, T). % Chama recursivamente a função para o restante das sequências.
% Caso recursivo: Se nenhuma sequência for encontrada, continua com o restante das coordenadas.
aplicaPadroes(Tabuleiro, [_|T]) :-
    aplicaPadroes(Tabuleiro, T). % Chama recursivamente a função para o restante das sequências.




% A função auxiliar contaVariaveis/2 conta o número de variáveis num tabuleiro.
contaVariaveis(Tabuleiro, Contador) :- 
    % Chama a função auxiliar contaVariaveisLinhas/3 com o tabuleiro, contador inicial 0 e retorna o contador final.
    contaVariaveisLinhas(Tabuleiro, 0, Contador).

% A função auxiliar contaVariaveisLinhas/3 conta o número de variáveis em todas as linhas de um tabuleiro.
% Caso base: Se não há mais linhas no tabuleiro, o contador final é o contador atual.
contaVariaveisLinhas([], Contador, Contador).
% Caso recursivo: Conta o número de variáveis na linha atual e soma ao contador atual.
contaVariaveisLinhas([Linha|T], ContadorAtual, Contador) :-
    contaVariaveisLinha(Linha, ContadorLinha), % Conta o número de variáveis na linha atual.
    NovoContador is ContadorAtual + ContadorLinha, % Atualiza o contador com o número de variáveis da linha atual.
    contaVariaveisLinhas(T, NovoContador, Contador). % Chama recursivamente a função para o restante das linhas.

% A função auxiliar contaVariaveisLinha/2 conta o número de variáveis em uma linha.
% Caso base: Se a linha estiver vazia, o contador é zero.
contaVariaveisLinha([], 0). 
% Caso recursivo: Se o primeiro elemento da linha é uma variável, incrementa o contador.
contaVariaveisLinha([H|T], Contador) :-
    var(H), !, % Verifica se o primeiro elemento é uma variável.
    contaVariaveisLinha(T, Contador1), % Chama recursivamente a função para o restante da linha.
    Contador is Contador1 + 1. % Incrementa o contador.
% Caso recursivo: Se o primeiro elemento da linha não é uma variável, continua com o restante da linha.
contaVariaveisLinha([_|T], Contador) :-
    contaVariaveisLinha(T, Contador). % Chama recursivamente a função para o restante da linha.




% A função resolve/2 resolve o tabuleiro de acordo com a estratégia definida.
resolve(E, Tabuleiro) :-
    % Conta o número inicial de variáveis no tabuleiro.
    contaVariaveis(Tabuleiro, ContadorInicial), !,
    % Obtém todas as coordenadas relevantes para a resolução.
    coordTodas(E, CoordTodas), !,
    % Aplica os padrões no tabuleiro com base nas coordenadas.
    aplicaPadroes(Tabuleiro, CoordTodas), !,
    % Fecha as listas de coordenadas no tabuleiro.
    fecha(Tabuleiro, CoordTodas), !,
    % Conta o número final de variáveis no tabuleiro após as operações.
    contaVariaveis(Tabuleiro, ContadorFinal), !,
    % Se o número de variáveis mudou, chama recursivamente a função para continuar a resolução.
    (ContadorInicial =\= ContadorFinal -> resolve(E, Tabuleiro) ; true), !.