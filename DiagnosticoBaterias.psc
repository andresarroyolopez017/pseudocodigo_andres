Funcion resultado <- SumaRecursiva(n)
    Si n = 0 Entonces
        resultado <- 0
    SiNo
        resultado <- n + SumaRecursiva(n - 1)
    FinSi
FinFuncion

Proceso DiagnosticoBaterias
	
    Definir cantidad, i Como Entero
    Definir carga Como Entero
    Definir altas, medias, bajas Como Entero
	
    altas <- 0
    medias <- 0
    bajas <- 0
	
    Escribir "Ingrese la cantidad de baterias:"
    Leer cantidad
	
    Mientras cantidad <= 0 Hacer
        Escribir "Cantidad invalida. Ingrese nuevamente:"
        Leer cantidad
    FinMientras
	
    Para i <- 1 Hasta cantidad Hacer
		
        Escribir "Ingrese el porcentaje de carga de la bateria ", i, ":"
        Leer carga
		
        Si carga >= 80 Entonces
            Escribir "Bateria Alta"
            altas <- altas + 1
        SiNo
            Si carga >= 30 Entonces
                Escribir "Bateria Media"
                medias <- medias + 1
            SiNo
                Escribir "Bateria Baja"
                bajas <- bajas + 1
            FinSi
        FinSi
		
    FinPara
	
    Escribir ""
    Escribir "RESUMEN"
    Escribir "Baterias Altas: ", altas
    Escribir "Baterias Medias: ", medias
    Escribir "Baterias Bajas: ", bajas
	
    Escribir "Suma recursiva de 1 hasta ", cantidad, ": ", SumaRecursiva(cantidad)
	
FinProceso