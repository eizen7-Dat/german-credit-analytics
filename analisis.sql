CREATE DATABASE german_credit

--ver columnas
SHOW COLUMNS FROM creditos;
--cambiar nombre del id
ALTER TABLE creditos RENAME COLUMN `ï»¿id` TO id;

USE german_credit;
SELECT COUNT(*) AS total, SUM(credit_amount) AS monto_total
FROM creditos;

--análisis por propósito
SELECT purpose,
       COUNT(*) AS cantidad,
       ROUND(AVG(credit_amount), 2) AS monto_promedio,
       ROUND(AVG(duration), 1) AS plazo_promedio
FROM creditos
GROUP BY purpose
ORDER BY cantidad DESC;

-- Perfil por edad y sexo
SELECT age_group, sex,
       COUNT(*) AS cantidad,
       ROUND(AVG(credit_amount), 2) AS monto_promedio
FROM creditos
GROUP BY age_group, sex
ORDER BY age_group, sex;

-- Vivienda, con su porcentaje del total
SELECT housing,
       COUNT(*) AS cantidad,
       ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER (), 1) AS porcentaje,
       ROUND(AVG(credit_amount), 2) AS monto_promedio
FROM creditos
GROUP BY housing
ORDER BY cantidad DESC;

-- Los 3 créditos más altos por propósito
SELECT *
FROM (
    SELECT id, purpose, credit_amount, duration,
           ROW_NUMBER() OVER (PARTITION BY purpose
                              ORDER BY credit_amount DESC) AS puesto
    FROM creditos
) t
WHERE puesto <= 3;