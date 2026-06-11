
	Algoritmo Torneo_De_Robots
		
		// DECLARACIÓN DE VARIABLES
		Definir modeloR1, modeloR2 Como Cadena
		Definir categoriaR1, categoriaR2 Como Cadena
		
		Definir energiaR1, energiaR2 Como Entero
		Definir fuerzaR1, fuerzaR2 Como Entero
		Definir velocidadR1, velocidadR2 Como Real
		Definir defensaR1, defensaR2 Como Entero
		Definir precisionR1, precisionR2 Como Entero
		
		Definir iniciativaR1, iniciativaR2 Como Real
		Definir danoR1, danoR2 Como Real
		Definir criticoR1, criticoR2 Como Real
		
		// ROBOT 1
		modeloR1 <- "Titan X"
		categoriaR1 <- "Pesado"
		energiaR1 <- 150
		fuerzaR1 <- 95
		velocidadR1 <- 6.5
		defensaR1 <- 80
		precisionR1 <- 90
		
		// ROBOT 2
		modeloR2 <- "Phantom Z"
		categoriaR2 <- "Ligero"
		energiaR2 <- 120
		fuerzaR2 <- 75
		velocidadR2 <- 9.5
		defensaR2 <- 60
		precisionR2 <- 95
		
		// MOSTRAR FICHAS
		Escribir "=============================="
		Escribir "ROBOT 1: ", modeloR1
		Escribir "Categoria: ", categoriaR1
		Escribir "Energia: ", energiaR1
		Escribir "Fuerza: ", fuerzaR1
		Escribir "Velocidad: ", velocidadR1
		Escribir "Defensa: ", defensaR1
		Escribir "Precision: ", precisionR1
		
		Escribir ""
		
		Escribir "ROBOT 2: ", modeloR2
		Escribir "Categoria: ", categoriaR2
		Escribir "Energia: ", energiaR2
		Escribir "Fuerza: ", fuerzaR2
		Escribir "Velocidad: ", velocidadR2
		Escribir "Defensa: ", defensaR2
		Escribir "Precision: ", precisionR2
		Escribir "=============================="
		
		// CALCULAR INICIATIVA
		iniciativaR1 <- (fuerzaR1 + velocidadR1 * 10) / 2
		iniciativaR2 <- (fuerzaR2 + velocidadR2 * 10) / 2
		
		Escribir ""
		Escribir "Iniciativa ", modeloR1, ": ", iniciativaR1
		Escribir "Iniciativa ", modeloR2, ": ", iniciativaR2
		
		// DAÑO BASE
		danoR1 <- fuerzaR1 - (defensaR2 * 0.30)
		danoR2 <- fuerzaR2 - (defensaR1 * 0.30)
		
		// BONO CRÍTICO
		criticoR1 <- precisionR1 * 0.10
		criticoR2 <- precisionR2 * 0.10
		
		danoR1 <- danoR1 + criticoR1
		danoR2 <- danoR2 + criticoR2
		
		// QUIÉN ATACA PRIMERO
		Si iniciativaR1 > iniciativaR2 Entonces
			
			energiaR2 <- energiaR2 - Trunc(danoR1)
			
			Si energiaR2 > 0 Entonces
				energiaR1 <- energiaR1 - Trunc(danoR2)
			FinSi
			
		Sino
			
			energiaR1 <- energiaR1 - Trunc(danoR2)
			
			Si energiaR1 > 0 Entonces
				energiaR2 <- energiaR2 - Trunc(danoR1)
			FinSi
			
		FinSi
		
		// RESULTADOS
		Escribir ""
		Escribir "Daño de ", modeloR1, ": ", Trunc(danoR1)
		Escribir "Daño de ", modeloR2, ": ", Trunc(danoR2)
		
		Escribir ""
		Escribir "Energia restante de ", modeloR1, ": ", energiaR1
		Escribir "Energia restante de ", modeloR2, ": ", energiaR2
		
		// DETERMINAR GANADOR
		Escribir ""
		
		Si energiaR1 > energiaR2 Entonces
			Escribir "CAMPEON DEL TORNEO: ", modeloR1
			Escribir "Ventaja final: ", energiaR1 - energiaR2, " puntos"
		Sino
			Si energiaR2 > energiaR1 Entonces
				Escribir "CAMPEON DEL TORNEO: ", modeloR2
				Escribir "Ventaja final: ", energiaR2 - energiaR1, " puntos"
			Sino
				Escribir "EMPATE TECNICO"
			FinSi
		FinSi
		

FinAlgoritmo
