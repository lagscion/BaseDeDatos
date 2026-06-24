
USE ferreteria_el_martillo;

-- ============================================================
-- 1. Mostrar toda la información registrada sobre los productos.
-- ============================================================
SELECT *
FROM Producto;

-- ============================================================
-- 2. Mostrar las categorías cuyo nombre comience por la letra H.
-- ============================================================
SELECT *
FROM Categoria
WHERE Nombre LIKE 'H%';

-- ============================================================
-- 3. Mostrar la referencia, el nombre y la marca de los productos
--    cuyo nombre comience por Martillo.
-- ============================================================
SELECT Codigo, Nombre_com, Marca
FROM Producto
WHERE Nombre_com LIKE 'Martillo%';

-- ============================================================
-- 4. Mostrar los productos cuya descripción contenga la palabra acero.
-- ============================================================
SELECT *
FROM Producto
WHERE Descripcion LIKE '%acero%';

-- ============================================================
-- 5. Mostrar los productos de la marca Truper que se encuentren disponibles.
-- ============================================================
SELECT *
FROM Producto
WHERE Marca = 'Truper'
  AND Estado = 'Disponible';

-- ============================================================
-- 6. Mostrar los productos cuya cantidad disponible sea menor
--    que su cantidad mínima.
-- ============================================================
SELECT *
FROM Producto
WHERE Cant_disp < Cant_min;

-- ============================================================
-- 7. Mostrar los productos cuya cantidad disponible sea menor que
--    la mínima o mayor que la máxima.
-- ============================================================
SELECT *
FROM Producto
WHERE Cant_disp < Cant_min
   OR Cant_disp > Cant_max;

-- ============================================================
-- 8. Mostrar los proveedores ubicados en Bogotá que se encuentren activos.
-- ============================================================
SELECT *
FROM Proveedores
WHERE Ciudad = 'Bogota'
  AND Estado = 'Activo';

-- ============================================================
-- 9. Mostrar los proveedores cuyo nombre contenga la palabra Industrial
--    o cuya ciudad sea Cali.
-- ============================================================
SELECT *
FROM Proveedores
WHERE Nombre LIKE '%Industrial%'
   OR Ciudad = 'Cali';

-- ============================================================
-- 10. Mostrar las ofertas de suministro cuyo tiempo estimado de entrega
--     sea superior a siete días o cuyo precio de compra sea mayor a 500000.
-- ============================================================
SELECT *
FROM reg_proveedores
WHERE dias_entrega > 7
   OR precio_compra > 500000;