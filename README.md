# -_proyecto_carga_40_clientes_Oracle_db_19c_-- :.
Proyecto: Carga de 40 clientes en Oracle Database 19c:

<img width="1536" height="1024" alt="image" src="https://github.com/user-attachments/assets/b7c2bb72-ef3f-4e71-81ac-eca7270eff40" />

<img width="940" height="388" alt="image" src="https://github.com/user-attachments/assets/2d2758d2-ff65-4603-82fa-f91754aaeb11" />
  
```

Procedimiento almacenado en PL/SQL para insertar 40 clientes de ejemplo
en la tabla CLIENTES mediante un ciclo FOR y consultar la
información después de realizar las inserciones.
1. Requisitos
  - Oracle Database 19c.
  - Oracle SQL Developer (o una herramienta compatible con PL/SQL).
  - Un usuario de base de datos con permisos para crear tablas,
    secuencias y procedimientos.

2. Estructura de ejecución
Ejecuta los scripts en este orden:
  1. Crear la tabla CLIENTES.
  2. Crear la secuencia SEQ_CLIENTES.
  3. Crear el procedimiento SP_CARGAR_CLIENTES.
  4. Ejecutar el procedimiento.
  5. Consultar y verificar los registros.

3. Crear la tabla CLIENTES
CREATE TABLE CLIENTES (
    ID_CLIENTE NUMBER PRIMARY KEY,
    NOMBRE VARCHAR2(100) NOT NULL,
    APELLIDO VARCHAR2(100) NOT NULL,
    CORREO VARCHAR2(150),
    TELEFONO VARCHAR2(20),
    CIUDAD VARCHAR2(100),
    FECHA_REGISTRO DATE DEFAULT SYSDATE
);

4. Crear la secuencia
La secuencia genera un identificador único para cada cliente.
CREATE SEQUENCE SEQ_CLIENTES
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

5. Crear el procedimiento almacenado
El procedimiento inserta 40 registros de ejemplo, confirma la
transacción y luego recorre los registros de la tabla para mostrarlos en
la consola de salida.

CREATE OR REPLACE PROCEDURE SP_CARGAR_CLIENTES
AS
BEGIN
    -- Insertar 40 clientes
    FOR I IN 1..40 LOOP
        INSERT INTO CLIENTES (
            ID_CLIENTE,
            NOMBRE,
            APELLIDO,
            CORREO,
            TELEFONO,
            CIUDAD,
            FECHA_REGISTRO
        )
        VALUES (
            SEQ_CLIENTES.NEXTVAL,
            'CLIENTE_' || I,
            'APELLIDO_' || I,
            'cliente' || I || '@correo.com',
            '30000000' || LPAD(I, 2, '0'),
            CASE MOD(I, 4)
                WHEN 0 THEN 'BOGOTA'
                WHEN 1 THEN 'MEDELLIN'
                WHEN 2 THEN 'CALI'
                ELSE 'ARMENIA'
            END,
            SYSDATE
        );
    END LOOP;

    -- Confirmar las inserciones
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('================================');
    DBMS_OUTPUT.PUT_LINE('CARGA DE CLIENTES FINALIZADA');
    DBMS_OUTPUT.PUT_LINE('TOTAL INSERTADOS EN ESTA EJECUCION: 40');
    DBMS_OUTPUT.PUT_LINE('================================');

    -- Consultar y mostrar los clientes
    FOR REGISTRO IN (
        SELECT
            ID_CLIENTE,
            NOMBRE,
            APELLIDO,
            CORREO,
            TELEFONO,
            CIUDAD,
            FECHA_REGISTRO
        FROM CLIENTES
        ORDER BY ID_CLIENTE
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || REGISTRO.ID_CLIENTE ||
            ' | NOMBRE: ' || REGISTRO.NOMBRE ||
            ' | APELLIDO: ' || REGISTRO.APELLIDO ||
            ' | CORREO: ' || REGISTRO.CORREO ||
            ' | TELEFONO: ' || REGISTRO.TELEFONO ||
            ' | CIUDAD: ' || REGISTRO.CIUDAD
        );
    END LOOP;

END SP_CARGAR_CLIENTES;
/

Importante: La consulta interna muestra todos los registros
existentes en CLIENTES, no solamente los 40 insertados en la
ejecución actual. Cada vez que se ejecuta el procedimiento se agregan
otros 40 registros. No se eliminan los registros anteriores.

6. Habilitar la salida de DBMS_OUTPUT
En Oracle SQL Developer, abre la pestaña DBMS Output, agrega o
habilita la conexión y ejecuta:
SET SERVEROUTPUT ON;

7. Ejecutar el procedimiento
BEGIN
    SP_CARGAR_CLIENTES;
END;
/
Al finalizar, la ventana DBMS Output mostrará el mensaje de confirmación
y los datos consultados.

8. Consultar los clientes
También puedes consultar directamente los registros desde una ventana
SQL Worksheet:
SELECT
    ID_CLIENTE,
    NOMBRE,
    APELLIDO,
    CORREO,
    TELEFONO,
    CIUDAD,
    FECHA_REGISTRO
FROM CLIENTES
ORDER BY ID_CLIENTE;

9. Verificar la cantidad de registros
SELECT COUNT(*) AS TOTAL_CLIENTES
FROM CLIENTES;
Si la tabla estaba vacía antes de ejecutar el procedimiento por primera
vez, el resultado será 40. Si lo ejecutas nuevamente, el total será
80, siempre que no se hayan eliminado registros.

10. Consultar los últimos 40 registros insertados
La siguiente consulta permite revisar los 40 identificadores más
recientes:
SELECT
    ID_CLIENTE,
    NOMBRE,
    APELLIDO,
    CORREO,
    TELEFONO,
    CIUDAD,
    FECHA_REGISTRO
FROM (
    SELECT
        ID_CLIENTE,
        NOMBRE,
        APELLIDO,
        CORREO,
        TELEFONO,
        CIUDAD,
        FECHA_REGISTRO
    FROM CLIENTES
    ORDER BY ID_CLIENTE DESC
)
WHERE ROWNUM <= 40
ORDER BY ID_CLIENTE;

11. Script completo de instalación y ejecución
Puedes copiar y ejecutar este bloque completo en Oracle SQL Developer,
preferiblemente con Run Script (F5):
-- ============================================
-- PROYECTO: CARGA DE 40 CLIENTES
-- BASE DE DATOS: ORACLE 19c
-- ============================================

SET SERVEROUTPUT ON;

-- 1. CREAR TABLA
CREATE TABLE CLIENTES (
    ID_CLIENTE NUMBER PRIMARY KEY,
    NOMBRE VARCHAR2(100) NOT NULL,
    APELLIDO VARCHAR2(100) NOT NULL,
    CORREO VARCHAR2(150),
    TELEFONO VARCHAR2(20),
    CIUDAD VARCHAR2(100),
    FECHA_REGISTRO DATE DEFAULT SYSDATE
);

-- 2. CREAR SECUENCIA
CREATE SEQUENCE SEQ_CLIENTES
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- 3. CREAR PROCEDIMIENTO
CREATE OR REPLACE PROCEDURE SP_CARGAR_CLIENTES
AS
BEGIN
    FOR I IN 1..40 LOOP
        INSERT INTO CLIENTES (
            ID_CLIENTE,
            NOMBRE,
            APELLIDO,
            CORREO,
            TELEFONO,
            CIUDAD,
            FECHA_REGISTRO
        )
        VALUES (
            SEQ_CLIENTES.NEXTVAL,
            'CLIENTE_' || I,
            'APELLIDO_' || I,
            'cliente' || I || '@correo.com',
            '30000000' || LPAD(I, 2, '0'),
            CASE MOD(I, 4)
                WHEN 0 THEN 'BOGOTA'
                WHEN 1 THEN 'MEDELLIN'
                WHEN 2 THEN 'CALI'
                ELSE 'ARMENIA'
            END,
            SYSDATE
        );
    END LOOP;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('CARGA FINALIZADA: 40 CLIENTES INSERTADOS');

    FOR REGISTRO IN (
        SELECT ID_CLIENTE, NOMBRE, APELLIDO,
               CORREO, TELEFONO, CIUDAD, FECHA_REGISTRO
        FROM CLIENTES
        ORDER BY ID_CLIENTE
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || REGISTRO.ID_CLIENTE ||
            ' | NOMBRE: ' || REGISTRO.NOMBRE ||
            ' | APELLIDO: ' || REGISTRO.APELLIDO ||
            ' | CORREO: ' || REGISTRO.CORREO ||
            ' | TELEFONO: ' || REGISTRO.TELEFONO ||
            ' | CIUDAD: ' || REGISTRO.CIUDAD
        );
    END LOOP;
END SP_CARGAR_CLIENTES;
/

-- 4. EJECUTAR PROCEDIMIENTO
BEGIN
    SP_CARGAR_CLIENTES;
END;
/

-- 5. CONSULTAR TOTAL
SELECT COUNT(*) AS TOTAL_CLIENTES
FROM CLIENTES;

-- 6. CONSULTAR INFORMACION
SELECT *
FROM CLIENTES
ORDER BY ID_CLIENTE;

Nota sobre la ejecución: El bloque completo de instalación está
pensado para ejecutarse una sola vez. Si vuelves a ejecutarlo, Oracle
informará que la tabla o la secuencia ya existen. Para una nueva carga,
ejecuta únicamente el bloque BEGIN SP_CARGAR_CLIENTES; END; /.

12. Estructura sugerida del proyecto
PROYECTO_CLIENTES_ORACLE19C/
│
├── README.md
│
├── sql/
│   ├── 01_CREAR_TABLA_CLIENTES.sql
│   ├── 02_CREAR_SECUENCIA.sql
│   ├── 03_PROCEDIMIENTO_CARGAR_CLIENTES.sql
│   ├── 04_EJECUTAR_PROCEDIMIENTO.sql
│   └── 05_CONSULTAR_CLIENTES.sql
│
└── docs/
    └── RESULTADO_EJECUCION.md

13. Resultado esperado
- Tabla CLIENTES creada correctamente.
- Secuencia SEQ_CLIENTES creada correctamente.
- Procedimiento SP_CARGAR_CLIENTES compilado correctamente.
- 40 clientes insertados por ejecución.
- Información consultada y mostrada mediante DBMS_OUTPUT.
- Registros disponibles para consultas SQL posteriores.

Tecnologías: Oracle Database 19c · SQL · PL/SQL · Oracle SQL
Developer.
:. . / . 
