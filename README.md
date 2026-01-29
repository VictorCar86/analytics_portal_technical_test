# Analytics Portal - Technical Test

Este proyecto es una aplicación web construida con **Django** para visualizar datos analíticos y gestionar información de ventas.

## 🚀 Pasos para ejecutar este proyecto

Este proyecto utiliza `uv` para la gestión moderna y rápida de dependencias. Dentro de la raíz del proyecto ejecutar:

### Opción 1: Usando `uv` (Recomendado)

1.  **Crear y activar un entorno virtual:**
    ```bash
    uv venv
    source .venv/bin/activate  # En Windows: .venv\Scripts\activate
    ```
2.  **Instalar dependencias y sincronizar el entorno:**
    ```bash
    uv sync
    ```
3.  **Ejecutar el servidor de desarrollo:**
    ```bash
    uv run manage.py runserver
    ```

### Opción 2: Usando `pip` y `python`

1.  **Crear y activar un entorno virtual:**
    ```bash
    python -m venv .venv
    source .venv/bin/activate  # En Windows: .venv\Scripts\activate
    ```
2.  **Instalar las dependencias:**
    ```bash
    pip install -r requirements.txt
    ```
3.  **Ejecutar el servidor de desarrollo:**
    ```bash
    python manage.py runserver
    ```

    La aplicación estará disponible en `http://127.0.0.1:8000/`.

## Decisiones técnicas tomadas

*   **Gestión con uv**: Se optó por `uv` y `pyproject.toml`, adicionalmente al archivo `requirements.txt`, para garantizar tiempos de instalación más rápidos y un manejo de versiones de dependencias más estricto y seguro.
*   **Vista de plantillas con TemplateView**: Uso del sistema de templates nativo de django para renderizar templates HTML dinámicos de forma server-side, utilizando vistas basadas en clases para un manejo más limpio del código.
*   **Listado de filas**: Se implementó un listado de filas para mostrar los datos de forma tabular y ordenada basado en el contenido de las columnas (cliente_id, fecha, valor, metrica).
*   **Uso de la URL principal**: Se configuró la URL principal para que despliegue el dashboard de forma directa al acceder al sitio.

## Principales aprendizajes

*   Manejo de consultas analíticas, por ejemplo, cómo planificar la transformación de requerimientos de negocio complejos (ventas por mes, top clientes) en consultas SQL eficientes (pensando a su vez en su equivalente en ORM).
*   Uso del método `fromtimestamp` de la librería `datetime` de Python para el manejo de timestamps.


## 📂 Localización de las Queries SQL

Las Queries SQL del Bloque 2 junto a las explicaciones requeridas se encuentran documentadas en el siguiente archivo dentro de la raíz del proyecto:
**@[consultas.sql]**

---

## Respuestas al Bloque 3 – Criterio Profesional

### 1. ¿Cómo abordarías un requerimiento técnicamente incorrecto solicitado por un cliente?
Lo principal es entender el objetivo principal del negocio antes de limitar la solución técnica. Si la solicitud es incorrecta o peligrosa es necesario explicar con claridad y sin tecnicismos excesivos los riesgos (seguridad, escalabilidad, costos) de esta solicitud. Inmediatamente propongo una alternativa técnica viable que cumpla el mismo objetivo buscado por el cliente, compartiendo alguna alternativa que pueda también acercarse a lo que se busca implementar.

### 2. ¿Qué harías si debes trabajar con una tecnología que no dominas y el proyecto ya inició?
En mi caso suelo tener una curva de aprendizaje rápida, es por ello que decido siempre informarme sobre la tecnología en cuestión, leo la documentación oficial para entender los fundamentos y ciclo de vida, reviso el código existente para entender patrones de uso y así poder tener más competencia en el uso de la herramienta a utilizar. Para medir mi progreso y validar mis enfoques suelo solicitar, en la medida de la disponibilidad, code reviews a compañeros con más experiencia para validar mis enfoques y aprender de mis errores tempranamente.

### 3. ¿Cómo aseguras calidad técnica cuando trabajas bajo presión de tiempo?
La presión de este tipo suele reducir el alcance pero no así la calidad del código. Me enfoco en un código simple y legible en lugar de optimizaciones prematuras (el principio de "keep it simple" suele ser muy útil para estos casos). Mantengo el uso de linters para evitar errores tontos y si es necesario, comunico qué funcionalidades secundarias se pueden posponer para asegurar que el core de la aplicación sea robusto y libre de bugs críticos.
