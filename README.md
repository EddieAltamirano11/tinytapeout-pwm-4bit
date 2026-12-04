# Proyecto 3 · PWM de 4 bits

Adaptación del ejercicio a la plantilla Verilog de Tiny Tapeout para GlobalFoundries. La descripción de los pines y del funcionamiento está en [la ficha del diseño](docs/info.md).

Para simular con Icarus Verilog y Python, ejecuta desde la raíz del proyecto:

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r test/requirements.txt
cd test
env PATH="../.venv/bin:$PATH" make
```

La prueba compara ambas salidas PWM con los valores esperados durante un periodo completo por cada ajuste. La simulación genera la forma de onda en `test/tb.fst`.
