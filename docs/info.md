## How it works

Los cuatro bits bajos de la entrada seleccionan cuántos de los 16 ciclos del periodo estarán en alto. La salida dedicada 0 genera la PWM y la salida 7 la replica. El reset activo en bajo lleva la fase a cero. Con el reloj de ejemplo de 16 kHz, la PWM tiene una frecuencia de 1 kHz.

## How to test

Aplica el reset, libéralo y selecciona un valor entre 0 y 15 en las cuatro entradas inferiores. Con 4, 8 y 12 se obtienen pulsos del 25 %, 50 % y 75 %. Con 0 la salida permanece baja y con 15 está alta durante 15 ciclos de cada 16.

## External hardware

Para observar los pulsos se puede conectar un osciloscopio o analizador lógico a la salida 0 y a tierra.
