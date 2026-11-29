# JogoDaVelha_ALG_GDP
Instituto Federal do Triângulo Mineiro |
Conceito de algoritmos |

Jogo da Velha em Portugol

Jogo da velha para dois jogadores no console, feito em Portugol.

Funcionalidades
Dois jogadores se alternando no mesmo computador
- O Jogador 1 escolhe entre X e O no início
- Tabuleiro 3x3 redesenhado a cada jogada
- Validação de entrada (linha e coluna entre 1 e 3) e de posições já ocupadas
- Detecção de vitória (linhas, colunas e diagonais) e de empate ("velha")
- Placar com vitórias de cada jogador, número de velhas e quem está liderando
- Ao sair, mostra o total de partidas e a quantidade de velhas

Como jogar
- Escolha o símbolo do Jogador 1 (1 para X, 2 para O).
- No menu, selecione 1 - jogar.
- Em cada rodada, informe a linha (L) e a coluna (C) da jogada, de 1 a 3.
- A partida termina quando alguém completa uma linha, coluna ou diagonal, ou quando o tabuleiro enche.
- Use 2 - Ver placar para consultar os resultados e 3 - sair para encerrar.

Estrutura do código

- inicio -	Inicializa o placar e define os símbolos dos jogadores
- escolhaJogador -	Permite ao Jogador 1 escolher X ou O
- menuInicio	- Menu principal (jogar, placar, sair)
- jogarVelha	- Controla uma partida completa: jogadas, validações e resultado
- desenhoTabuleiro	- Exibe o tabuleiro no console
- verPlacar	- Mostra o placar e quem lidera
- sairJogo	- Exibe o resumo final e encerra o programa

Autores: 
- Ryan Gabriel Fernandes de Rezende
- Alan Felipe Vaz e Silva 
