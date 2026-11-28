#include <stdio.h> // biblioteca estandar input output

int _stdcall sumar(int primero, int segundo); //se hace el llamado a sumar del asm que recibe dos parametros de tipo entero

int main(void) {	// se crea la funcion que va a imprimir el resultado
	int primero = 20;
	int segundo = 47;

	int resultado = sumar(primero, segundo); //llama la funcion del asm que sumara los valores

	printf("Resultado: %d", resultado); // imprime los resultados %d imprime decimales

	return 0;// devuelve 0 para el buen funcionamiento del programa
}