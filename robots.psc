Algoritmo sin_titulo
		
		Definir energiaR1, energiaR2 Como Real
		Definir fuerzaR1, fuerzaR2 Como Real
		Definir velocidadR1, velocidadR2 Como Real
		Definir iniciativaR1, iniciativaR2 Como Real
		Definir danoR1, danoR2 Como Real
		Definir esquiva Como Entero
		
		// Datos de IronClad X
		energiaR1 <- 120
		fuerzaR1 <- 85
		velocidadR1 <- 4.2
		
		// Datos de SwiftBot Z
		energiaR2 <- 90
		fuerzaR2 <- 60
		velocidadR2 <- 7.8
		
		Escribir "===== TORNEO DE ROBOTS ====="
		
		// Calcular iniciativa
		iniciativaR1 <- (fuerzaR1 * velocidadR1) / 10
		iniciativaR2 <- (fuerzaR2 * velocidadR2) / 10
		
		Escribir "Iniciativa IronClad X: ", iniciativaR1
		Escribir "Iniciativa SwiftBot Z: ", iniciativaR2
		
		// Daño base
		danoR1 <- fuerzaR1 * 0.75
		danoR2 <- fuerzaR2 * 0.75
		
		// Determinar quién ataca primero
		Si iniciativaR1 > iniciativaR2 Entonces
			
			Escribir "IronClad X ataca primero"
			
			// SwiftBot puede esquivar
			esquiva <- Aleatorio(1,100)
			
			Si esquiva <= 20 Entonces
				Escribir "SwiftBot Z esquiva el ataque"
			Sino
				energiaR2 <- energiaR2 - danoR1
				Escribir "SwiftBot recibe ", danoR1, " de daño"
			FinSi
			
			// Contraataque de SwiftBot
			energiaR1 <- energiaR1 - (danoR2 * 0.8)
			Escribir "IronClad recibe ", danoR2 * 0.8, " de daño"
			
		Sino
			
			Si iniciativaR2 > iniciativaR1 Entonces
				
				Escribir "SwiftBot Z ataca primero"
				
				energiaR1 <- energiaR1 - (danoR2 * 0.8)
				Escribir "IronClad recibe ", danoR2 * 0.8, " de daño"
				
				esquiva <- Aleatorio(1,100)
				
				Si esquiva <= 20 Entonces
					Escribir "SwiftBot Z esquiva el contraataque"
				Sino
					energiaR2 <- energiaR2 - danoR1
					Escribir "SwiftBot recibe ", danoR1, " de daño"
				FinSi
				
			Sino
				
				Escribir "Empate de iniciativa"
				
				energiaR1 <- energiaR1 - (danoR2 * 0.8)
				energiaR2 <- energiaR2 - danoR1
				
			FinSi
			
		FinSi
		
		Escribir ""
		Escribir "Energia final IronClad X: ", energiaR1
		Escribir "Energia final SwiftBot Z: ", energiaR2
		
		// Posibles resultados
		Si energiaR1 > energiaR2 Entonces
			Escribir "GANADOR: IronClad X"
		Sino
			Si energiaR2 > energiaR1 Entonces
				Escribir "GANADOR: SwiftBot Z"
			Sino
				Escribir "EMPATE TOTAL"
			FinSi
		FinSi
		
	
FinAlgoritmo
