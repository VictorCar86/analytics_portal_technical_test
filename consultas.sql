-- 1. Total de ventas por cliente
SELECT cliente_id, SUM(valor_venta) as total_ventas
FROM project.dataset.ventas_diarias
GROUP BY cliente_id;

-- 2. Total de ventas por mes
SELECT DATE_TRUNC('month', fecha) as mes, SUM(valor_venta) as total_ventas
FROM project.dataset.ventas_diarias
GROUP BY mes;

-- 3. Top 5 clientes por ventas
SELECT cliente_id, SUM(valor_venta) as total_ventas
FROM project.dataset.ventas_diarias
GROUP BY cliente_id
ORDER BY total_ventas DESC
LIMIT 5;

-- Explicación de consumo (Django):

-- Backend:
--    - Conexión:
--    -- De ser necesario utilizar de forma obligatoria la estructura de SQL, ejecutaría las consultas SQL directamente con el método cursor de Django para consultar modelos construidos con el ORM de Django.
--    -- En caso de que no sea obligatorio, utilizaría el ORM de django consumiendo la estructura traducida a un modelo que albergue la estructura de los datos.
--    -- Si es un dataset externo, utilizaría los métodos de conexión que ofrezca la API o el servicio que exponga los datos (Librería, llamados HTTP, etc).
--    - Lógica:
--    -- Crearía una vista dedicada que ejecute las consultas SQL para hacer uso de los datos en un template HTML.
--    -- En caso de requerirse, haría un serializado de los datos a JSON para un manejo de los mismos por medio de django REST framework.

-- Frontend:
--    - Presentación:
--    -- Si es una web práctica, pasaría los datos a un template de django y los mostraría en un template HTML usando etiquetas {% for %} para desplegar los datos del contexto en el maquetado correspondiente.
--    - Externalización:
--    -- Para que sea más sencillo de utilizar en diferentes entornos, enviaría los datos vía API a un frontend individualizado (Web, Mobile, etc).