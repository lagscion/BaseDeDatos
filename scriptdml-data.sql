
USE ferreteria_el_martillo;

INSERT INTO Categoria (id_categoria, Nombre, Descripcion) VALUES
(1, 'Herramientas',   'Herramientas manuales para reparaciones generales'),
(2, 'Electricidad',   'Materiales y accesorios para instalaciones electricas'),
(3, 'Plomeria',       'Tuberias, llaves y accesorios para agua'),
(4, 'Pinturas',       'Pinturas, brochas y accesorios de acabado'),
(5, 'Seguridad',      'Elementos de proteccion personal'),
(6, 'Ferreteria',     'Tornillos, clavos y anclajes en general'),
(7, 'Jardineria',     'Herramientas para mantenimiento de jardines'),
(8, 'Adhesivos',      'Pegantes, cintas y selladores'),
(9, 'Iluminacion',    'Bombillos, lamparas y accesorios de luz'),
(10, 'Cerrajeria',    'Cerraduras, candados y llaves');

INSERT INTO Ubicacion_Her (id_ubicacion, Pasillo, Estante) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 2, 1),
(5, 2, 2),
(6, 3, 1),
(7, 3, 2),
(8, 4, 1),
(9, 4, 2),
(10, 5, 1);

INSERT INTO Proveedores (Identificacion, Nombre, Persona_contacto, Telefono, Correo_electronico, Dirreccion, Ciudad, Estado) VALUES
('900111222', 'Truper Colombia',      'Carlos Ramirez',   '3001112233', 'contacto@truper.co',      'Calle 10 #5-20',  'Bogota',       'Activo'),
('900222333', 'Distribuciones Indu',  'Laura Gomez',      '3002223344', 'ventas@distindu.co',      'Av 30 #45-10',    'Bogota',       'Activo'),
('900333444', 'Ferrelectricos SAS',   'Andres Torres',    '3003334455', 'info@ferrelectricos.co',  'Calle 80 #20-15', 'Medellin',     'Activo'),
('900444555', 'Plomeria Total',       'Diana Perez',      '3004445566', 'contacto@plomeriatotal.co','Carrera 50 #12-30','Cali',        'Activo'),
('900555666', 'Pinturas Industrial',  'Jorge Salazar',    '3005556677', 'ventas@pinturasindu.co',  'Calle 5 #8-90',   'Cali',         'Activo'),
('900666777', 'Seguridad y Equipos',  'Marta Lopez',      '3006667788', 'info@seguridadyequipos.co','Av 6 #22-40',     'Bucaramanga',  'Activo'),
('900777888', 'Jardin Express',       'Felipe Castro',    '3007778899', 'contacto@jardinexpress.co','Calle 45 #9-12', 'Bogota',       'Inactivo'),
('900888999', 'Adhesivos del Norte',  'Paula Mendez',      '3008889900', 'ventas@adhesivosnorte.co','Carrera 12 #34-56','Barranquilla','Activo'),
('900999000', 'Iluminacion Moderna',  'Ricardo Diaz',      '3009990011', 'info@iluminacionmod.co',  'Calle 70 #15-25', 'Bogota',       'Activo'),
('901000111', 'Cerrajeria Nacional',  'Sandra Ruiz',       '3010001122', 'contacto@cerrajerianal.co','Av 19 #40-30',   'Medellin',     'Activo');

INSERT INTO Producto (Codigo, id_categoria, id_ubicacion, Nombre_com, Descripcion, Marca, Unidad_venta, Precio_venta, Estado, Cant_min, Cant_max, Cant_disp) VALUES
(1, 1, 1,  'Martillo Carpintero',   'Martillo con cabeza de acero y mango de fibra',     'Truper',   1, 35000,  'Disponible',    5,  50, 20),
(2, 1, 2,  'Martillo de Goma',      'Martillo con cabeza de goma para acabados',          'Stanley',  1, 28000,  'Disponible',    5,  40, 3),
(3, 2, 3,  'Cable Electrico 12 AWG','Cable de cobre calibre 12 para instalaciones',       'Centelsa', 1, 1200,   'Disponible',   20, 200, 150),
(4, 3, 4,  'Tubo PVC 1/2 pulgada',  'Tubo de PVC para instalaciones de agua fria',        'Pavco',    1, 8500,   'Disponible',   10, 100, 5),
(5, 4, 5,  'Pintura Acrilica Blanca','Pintura acrilica para interiores color blanco',     'Pintuco',  1, 65000,  'Disponible',    3,  30, 12),
(6, 5, 6,  'Casco de Seguridad',    'Casco de proteccion industrial color amarillo',      '3M',       1, 42000,  'Disponible',    5,  25, 8),
(7, 6, 7,  'Tornillos Autorroscantes','Caja de tornillos autorroscantes de acero',        'Truper',   1, 15000,  'Disponible',   10,  80, 60),
(8, 7, 8,  'Tijeras de Podar',      'Tijeras manuales para podar plantas',                'Truper',   1, 32000,  'Descontinuado', 5,  20, 0),
(9, 9, 9,  'Bombillo LED 9W',       'Bombillo LED bajo consumo luz blanca',               'Sylvania', 1, 9000,   'Disponible',   15, 150, 100),
(10, 10, 10,'Candado de Seguridad', 'Candado de acero con llave de alta seguridad',       'Yale',     1, 22000,  'Disponible',    8,  60, 25);

INSERT INTO reg_proveedores (Codigo_producto, Identificacion_proveedor, ref_proveedor, precio_compra, dias_entrega, Estado) VALUES
(1, '900111222', 5001, 22000, 5,  'Activo'),
(2, '900222333', 5002, 18000, 7,  'Activo'),
(3, '900333444', 5003, 800,   3,  'Activo'),
(4, '900444555', 5004, 6000,  10, 'Activo'),
(5, '900555666', 5005, 48000, 6,  'Activo'),
(6, '900666777', 5006, 30000, 4,  'Activo'),
(7, '900111222', 5007, 10000, 8,  'Activo'),
(8, '900777888', 5008, 21000, 12, 'Inactivo'),
(9, '900999000', 5009, 6000,  2,  'Activo'),
(10,'901000111', 5010, 15000, 5,  'Activo');