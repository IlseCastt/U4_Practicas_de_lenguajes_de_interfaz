#include <stdio.h>

/*llamado del procedimiento sumar.asm*/

int _stdcall sumar(int primero, int segundo); /*existe en ensamblador un procedimiento estandar llamado sumar y que recibe 2 valores enteros*/

int main(void)
{
	int primero = 20; /*primer valor a sumar*/
	int segundo = 13; /*segundo valor*/

	int resultado = sumar(primero, segundo); /*se llama al procedimiento y se otorgan los valores*/

	printf("Resultado: %d", resultado); /*se imprime el resultado*/

	return 0; /*termino correctamente el programa*/
};