programa{
	inclua biblioteca Util --> u

	funcao desenhoTabuleiro(cadeia velha[][]){
		escreva("\n    C: 1 "," C: 2 "," C: 3 \n")
		escreva("L: 1   ",velha[0][0]," | ",velha[0][1]," | ",velha[0][2],"  \n")
		escreva("    ------------\n")
		escreva("L: 2   ",velha[1][0]," | ",velha[1][1]," | ",velha[1][2],"  \n")
		escreva("    ------------\n")
		escreva("L: 3   ",velha[2][0]," | ",velha[2][1]," | ",velha[2][2],"  \n")
	}

	funcao jogarVelha(cadeia velha[][], cadeia jogador1, cadeia jogador2, inteiro venc[]){
		cadeia pausa
		inteiro linha, coluna
		inteiro rodada = 0
		logico vencedor = verdadeiro
		logico validPos = verdadeiro
		//zerar a  velha
		para(inteiro i = 0; i < 3; i++){
			para(inteiro j = 0; j < 3; j++){
				velha[i][j] = ""	
			}
		}

		faca{
			para(inteiro jogada = 0; jogada < 9; jogada++){
				rodada = jogada
				se(jogada % 2 == 0){
					validPos = verdadeiro
					faca{
						faca{
							limpa()
							escreva("Rodada = ", rodada+1)
							desenhoTabuleiro(velha)
							escreva("Jogador 1\n")
							escreva("Digite sua jogada com Linha e Coluna!(Somente números)\n")
							escreva("L: ")
							leia(linha)
							escreva("\nC: ")
							leia(coluna)
							

							se(linha < 1 ou coluna < 1 ou linha > 3 ou coluna > 3){
								limpa()
								escreva("Entradas inválidas, digite novamente!")
								u.aguarde(1300)
							}
						}enquanto(linha < 1 ou coluna < 1 ou linha > 3 ou coluna > 3)
						
						se(velha[linha-1][coluna-1] == ""){
							velha[linha-1][coluna-1] = jogador1
							validPos = falso
						}senao{
							limpa()
							escreva("Posição já ocupada, digite novamente.")
							u.aguarde(1300)
						}
					}enquanto(validPos)
				
				}senao{
					validPos = verdadeiro
					faca{
						faca{
							limpa()
							escreva("Rodada = ", rodada+1)
							desenhoTabuleiro(velha)
							escreva("Jogador 2\n")
							escreva("Digite sua jogada com Linha e Coluna!(Somente números)\n")
							escreva("L: ")
							leia(linha)
							escreva("\nC: ")
							leia(coluna)
							se(linha < 1 ou coluna < 1 ou linha > 3 ou coluna > 3){
								limpa()
								escreva("Entradas inválidas, digite novamente!")
								u.aguarde(1300)
							}
						}enquanto(linha < 1 ou coluna < 1 ou linha > 3 ou coluna > 3)
			
						se(velha[linha-1][coluna-1] == ""){
							velha[linha-1][coluna-1] = jogador2
							validPos = falso
						}senao{
							limpa()
							escreva("Posição já ocupada, digite novamente.")
							u.aguarde(1300)
						}
					}enquanto(validPos)	
					
				}
				se(velha[0][0] == jogador1 e velha[0][1] == jogador1 e velha[0][2] == jogador1 
				ou velha[1][0] == jogador1 e velha[1][1] == jogador1 e velha[1][2] == jogador1 
				ou velha[2][0] == jogador1 e velha[2][1] == jogador1 e velha[2][2] == jogador1 
				ou velha[0][0] == jogador1 e velha[1][1] == jogador1 e velha[2][2] == jogador1 
				ou velha[2][0] == jogador1 e velha[1][1] == jogador1 e velha[0][2] == jogador1
				ou velha[0][0] == jogador1 e velha[1][0] == jogador1 e velha[2][0] == jogador1
				ou velha[0][1] == jogador1 e velha[1][1] == jogador1 e velha[2][1] == jogador1
				ou velha[0][2] == jogador1 e velha[1][2] == jogador1 e velha[2][2] == jogador1){
					limpa()
					desenhoTabuleiro(velha)
					escreva("Jogador 1 venceu!\n")
					escreva("Pressione enter para continuar...\n")
					leia(pausa)
					vencedor = falso	
					venc[0]++
					pare
				}
				se(velha[0][0] == jogador2 e velha[0][1] == jogador2 e velha[0][2] == jogador2 
				ou velha[1][0] == jogador2 e velha[1][1] == jogador2 e velha[1][2] == jogador2 
				ou velha[2][0] == jogador2 e velha[2][1] == jogador2 e velha[2][2] == jogador2 
				ou velha[0][0] == jogador2 e velha[1][1] == jogador2 e velha[2][2] == jogador2 
				ou velha[2][0] == jogador2 e velha[1][1] == jogador2 e velha[0][2] == jogador2
				ou velha[0][0] == jogador2 e velha[1][0] == jogador2 e velha[2][0] == jogador2
				ou velha[0][1] == jogador2 e velha[1][1] == jogador2 e velha[2][1] == jogador2
				ou velha[0][2] == jogador2 e velha[1][2] == jogador2 e velha[2][2] == jogador2){
					limpa()
					desenhoTabuleiro(velha)
					escreva("Jogador 2 venceu!\n")
					escreva("Pressione enter para continuar...\n")
					leia(pausa)
					vencedor = falso	
					venc[1]++
					pare
				}
			}
			se(rodada == 8 e vencedor){
				
				limpa()
				desenhoTabuleiro(velha)
				escreva("Velha! nenhum vencedor!\n")
				escreva("Pressione enter para continuar...")
				leia(pausa)
				vencedor = falso
				venc[2]++
			}
		}enquanto(rodada != 8 e vencedor)
	}

	funcao verPlacar(inteiro venc[]){
		inteiro maisVitorias = 0
		cadeia pausa
		para(inteiro i = 0; i < 3; i++){
			se(venc[i] > venc[maisVitorias]){
				maisVitorias = i
			}
		}
			limpa()
			escreva("==============\n")
			escreva("    placar    \n")
			escreva("==============\n")
			
			escreva("Jogador 1 venceu: ", venc[0]," vez(es)\n")
			escreva("Jogador 2 venceu: ", venc[1]," vez(es)\n")
			escreva("O jogo deu velha: ", venc[2]," vez(es)\n")
	
			se(venc[0] == venc[1] e venc[1] == venc[2]){
				escreva("\nO placar está empatado!\n")
			}senao se(maisVitorias == 2){
				escreva("A velha está liderando o placar!\n")
			}senao{
				escreva("O jogador ", maisVitorias+1, " está liderando o placar\n")
			}
			escreva("Pressione enter para continuar...\n")
			leia(pausa)
		
	}

	funcao inteiro escolhaJogador(inteiro jogador){
		logico sair = verdadeiro
		inteiro esc
		cadeia pausa
		
		faca{
			limpa()
			escreva("============================\n")
			escreva("Jogador 1, escolha X ou O \n")
			escreva("============================\n")
			escreva("1 - X\n",
				   "2 - O\n")
			leia(esc)
			se(esc < 1 ou esc > 2){
				escreva("\n")
				escreva("entrada inválida!\n")
				u.aguarde(1500)
			}senao{
				se(esc == 1){
					limpa()
					escreva("==============\n")
					escreva("Jogador 1 : ", "X\n", "Jogador 2 : O\n")
					escreva("==============\n")
					escreva("pressione enter para continuar.\n")
					leia(pausa)
					sair = falso
				}senao{
					limpa()
					escreva("==============\n")
					escreva("Jogador 1 : ", "O\n", "Jogador 2 : X\n")
					escreva("==============\n")
					escreva("pressione enter para continuar.\n")
					leia(pausa)
					sair = falso
				}
			}
		}enquanto(sair)
		
		retorne esc
	}

	funcao sairJogo(inteiro placar[]){
		inteiro somaJogos = 0
		cadeia pausa
		para(inteiro i = 0; i < 3; i++){
			
			somaJogos = somaJogos + placar[i]
		}
		limpa()
		escreva("O total de partidas foi de: ", somaJogos, "!\n")
		escreva("A quantidade de velhas é de: ", placar[2],"!\n")
		
		escreva("Saindo do programa!\n")
		escreva("Pressione enter para continuar...\n")
		leia(pausa)
		
	}

	funcao menuInicio(cadeia velha[][], cadeia jogador1, cadeia jogador2, inteiro placar[]){
		logico sair = verdadeiro
		inteiro menu = 0
		faca{
			limpa()
			escreva("================\n")
			escreva("  jogo da velha \n")
			escreva("================\n")
			
			escreva("1 - jogar\n",
				   "2 - Ver placar\n",
				   "3 - sair\n")
			leia(menu)

			escolha(menu){

				//jogar
				caso 1:
					jogarVelha(velha, jogador1, jogador2, placar)
				pare
				
				//Ver placar de vencedores
				caso 2:
					verPlacar(placar)
				pare
				
				//Sair do programa
				caso 3:
					sairJogo(placar)
					sair = falso
				pare
			}

			
		}enquanto(sair)
	}
	
	funcao inicio(){
		cadeia velha[3][3], jogador1, jogador2
		inteiro jogador
		inteiro escJogador = 0
		inteiro placar[3]

		escreva("==================\n")
		escreva("   jogo da velha  \n")
		escreva("==================\n")
		u.aguarde(2000)
		limpa()
		
		jogador = escolhaJogador(escJogador)
		
		se(jogador == 1){
			jogador1 = "X"
			jogador2 = "O"
		}senao{
			jogador1 = "O"
			jogador2 = "X"
		}
		//zerar a  velha
		para(inteiro i = 0; i < 3; i++){
			placar[i] = 0	

		}
		menuInicio(velha, jogador1, jogador2, placar)
	}
}
