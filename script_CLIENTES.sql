-- tabla clientes.
CREATE TABLE CLIENTES(
    ID_CLIENTE NUMBER PRIMARY KEY,
    NOMBRE VARCHAR2(100) NOT NULL,
    APELLIDO VARCHAR2(100) NOT NULL,
    CORREO VARCHAR2(150),
    TELEFONO VARCHAR2(20),
    CIUDAD VARCHAR2(100),
    FECHA_REGISTRO DATE DEFAULT SYSDATE 
);  

COMMIT;

CREATE SEQUENCE SEQ_CLIENTES
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

COMMIT;

-- SP insercion de 40 registros .
CREATE OR REPLACE PROCEDURE SP_CARGAR_CLIENTES
AS
BEGIN
    -- insertar 40 clientes!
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
        'APELLIDO' || I,
        'CLIENTE' || I || '@correo.com',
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
     
     -- confirmar las inserciones.
     COMMIT;
     
    DBMS_OUTPUT.PUT_LINE('================================');
    DBMS_OUTPUT.PUT_LINE('CARGA DE CLIENTES FINALIZADA');
    DBMS_OUTPUT.PUT_LINE('TOTAL INSERTADOS EN ESTA EJECUCION: 40');
    DBMS_OUTPUT.PUT_LINE('================================');
    
    -- consultar y mostrar los clientes.
    FOR REGISTRO IN (
        SELECT
            ID_CLIENTE,
            NOMBRE,
            APELLIDO,
            CORREO,
            TELEFONO,
            CIUDAD,
            FECHA_REGISTRO
        FROM CLIENTES ORDER BY ID_CLIENTE)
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

COMMIT;        

-- habilitar las salida de DBMS_OUTPUT!
SET SERVEROUTPUT ON;

-- ejecutar el procedimiento.
BEGIN
    SP_CARGAR_CLIENTES;
END;
/