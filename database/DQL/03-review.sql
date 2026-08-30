/*
=============================================
            Funciones de ventana
=============================================
*/

/*
=============================================
        Ranking de mayores ventas
=============================================
*/
-- Obtener el listado de todas las ventas ordenadas por monto de mayor a menor, asignando un número de posición (ranking) general a cada venta (ROW_NUMBER()).
SELECT 
    fecha,
    vendedor,
    monto,
    ROW_NUMBER() OVER (ORDER BY monto DESC) AS ranking
FROM ventas_vendedores
ORDER BY monto DESC;



/*
=============================================
      Porcentaje sobre el total del mes
=============================================
*/
-- Calcular qué porcentaje representa cada venta individual respecto al total general de ventas registradas en todo el mes correspondiente (SUM() OVER()).

SELECT 
    fecha,
    vendedor,
    monto,
    ROUND(
        (monto / SUM(monto) OVER (PARTITION BY EXTRACT(YEAR FROM fecha), EXTRACT(MONTH FROM fecha))) * 100, 
        2
    ) AS porcentaje_del_mes
FROM ventas_vendedores
ORDER BY fecha;
/*
=============================================
                  CTE
=============================================
*/
-- Obtener un reporte con el total acumulado de ventas y el promedio por transacción de cada vendedor durante todo el período registrado. A través de una CTE, calcular estas métricas y luego filtrar en la consulta principal únicamente a los vendedores cuya venta promedio por transacción sea superior a $200.00, ordenando los resultados de mayor a menor según el monto total vendido.

WITH reporte AS (
  SELECT vendedor, SUM(monto) AS monto_total, AVG(monto) AS promedio_venta
  FROM ventas_vendedores
  GROUP BY vendedor
)
SELECT * 
FROM reporte
WHERE promedio_venta > 200.00
ORDER BY monto_total DESC;