programa
{
	real saldo = 300.00
	cadeia name
 	inteiro opcao = 0 
	funcao inicio()
	{ 
 //Ao acessar o sistema, pergunte o nome do usuário e diga "Olá {Nome} é um prazer ter você por aqui!"
	escreva("Informe o seu nome: ")
	leia (name)
	escreva("Olá ",name, " que bom tê-lo aqui \n")
	menu()
	}
	funcao menu (){
	enquanto (opcao != 5) {
	
 	escreva("Escolha uma opção para prosseguir:\n")
 	escreva("1 - Ver saldo\n")
 	escreva("2 - Fazer depósito\n")
 	escreva("3 - Realizar transferência\n")
 	escreva("4 - Ver extrato\n")
 	escreva("5 - Sair\n")
 	leia(opcao)
	
	se(opcao == 1)			{
		verSaldo()
	}
	senao se (opcao == 2)	{
		fazerDpt()
	}
	senao se (opcao == 3)	{
		realizarTnf()
	}
	senao se (opcao == 4)	{
		verExtrato()
		}
	senao se (opcao == 5) 	{
		sair()
		}
		senao 			{
			erro()		
	}
	}
	}
	funcao verSaldo () 		{
		escreva ("Saldo atual: ",saldo, "\n")	
	}
	funcao fazerDpt ()	{
		real deposito
			escreva("Qual é o valor que deseja depositar? \n")
			leia (deposito)
		enquanto (deposito < 0)  {
			escreva("Não foi possível realizar o deposito.\nDigite um valor válido:")
		}
			escreva("Valor depositado com sucesso!\n")
		saldo = saldo + deposito
		}
	
	funcao realizarTnf(){
		real valor
			escreva("Informe o valor da transferência: ")
			leia(valor)
		enquanto (valor > saldo ou valor <= 0 ) 		{
			escreva("Ooops. Operação não autorizada! Digite um valor válido: \n")
		 	leia(valor)
		}
 			escreva("Valor tranferido com sucesso! \n")
 		saldo = saldo - valor	
	}
	funcao verExtrato () {
		real kitkat = 4.40
		real wheyPro = 85.98
		real luz = 132.45
		real agua = 81.78
		real satt
		real deposito = 250
		
		escreva("Extrato completo: ")
		escreva("\nSilmar Loja - 11/02/26\n",saldo,"\n -",wheyPro + kitkat, "\nSaldo: ",saldo - (wheyPro + kitkat))
		satt = saldo - (wheyPro + kitkat)
		escreva("\nTranferência Recebida de Leila Pereira - 12/02/26\n ",satt, "\n +", deposito, "\nSaldo: " ,satt + deposito  )
		satt = satt + deposito
		escreva("\nEnel São Paulo - 15/02/26\n" ,satt,"\nSaldo: " ,satt - luz, "\n")
		satt = satt - luz
		escreva("Sabesp LTDA - 16/02/26 \n" ,satt, "\nSaldo: " ,satt - agua, "\n")
		satt= satt - agua	
	}
	funcao erro(){
		escreva("ERRO!\nOpção Invalida. ")	
	}
	funcao sair(){
		escreva("Obrigado! ",name, ". Foi um prazer ter você aqui!")	
		}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 0; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */