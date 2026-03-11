# Descodificador de Tonos DTMF en MATLAB

Este proyecto consiste en el diseño y desarrollo de un sistema capaz de identificar los dígitos marcados en un teclado telefónico a partir de grabaciones de audio. El sistema analiza los tonos DTMF (Dual-Tone Multi-Frequency), que están compuestos por la suma de dos sinusoides de frecuencias específicas según la norma de telefonía.

## Metodología Técnica
Para la identificación de los dígitos, el programa procesa la señal de audio siguiendo estas etapas:

* **Segmentación (Windowing):** La señal se divide en segmentos temporales de 30 ms para un análisis localizado.
* **Filtrado Digital:** Se han implementado dos tipos de arquitecturas de filtrado para comparar su eficiencia:
    * **Filtros FIR (Finite Impulse Response):** Utilizados para una respuesta estable en fase.
    * **Filtros IIR (Infinite Impulse Response):** Implementados mediante filtros Butterworth para lograr una caída más pronunciada con un menor orden de filtrado.
* **Análisis de Energía:** Para cada ventana de tiempo, la señal pasa por un banco de 7 filtros paso-banda (centrados en las frecuencias estándar DTMF: 697, 770, 852, 941, 1209, 1336 y 1477 Hz). Se calcula la energía media a la salida de cada filtro para determinar qué dos frecuencias están presentes y, por tanto, qué número se ha pulsado.

## Estructura del Proyecto
El repositorio incluye tanto el motor de descodificación como herramientas para la generación de señales de prueba:

* **Generadores:** * `gendtmf.m`: Genera los tonos correspondientes a una cadena de caracteres.
    * `gennumwav.m` y `generador_numeros.m`: Crean archivos .wav con secuencias numéricas para testeo.
* **Descodificadores:**
    * `decdtmffir.m`: Algoritmo de detección basado en filtros FIR.
    * `decdtmiir.m`: Algoritmo de detección basado en filtros IIR.
* **Muestras de audio:** Archivos .wav (`num1`, `num2`, etc.) utilizados para validar la precisión del sistema.

## Conclusiones
El sistema ha demostrado una alta precisión en la identificación de tonos, permitiendo reconstruir números de teléfono completos a partir de señales ruidosas o grabaciones reales. El uso de filtros IIR Butterworth ha resultado ser más eficiente computacionalmente para lograr el mismo nivel de selectividad de frecuencia que los filtros FIR de orden alto.