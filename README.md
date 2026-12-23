# Análisis de cartera de créditos (German Credit)

Proyecto de data analytics con **Excel, SQL (MySQL), Python y Power BI** sobre 1000 solicitantes de crédito en Alemania.

## Objetivo

1. ¿Quiénes piden créditos?
2. ¿Para qué los piden, por cuánto y a qué plazo?
3. ¿Qué perfiles de clientes existen?

## Datos

Versión simplificada del conjunto *German Credit Data* del Prof. Hofmann (UCI), publicada en Kaggle. Los montos están en marcos alemanes (DM). Esta versión no incluye la etiqueta de riesgo, por lo que el análisis es descriptivo y **no predice impagos**.

## Proceso por herramienta

### 1. Excel: limpieza

- Separé en columnas los datos que venían en una sola.
- Reemplacé los `NA` por `unknown`.
- Creé las columnas `age_group`, `job_desc` y `monthly_payment` (monto / plazo, sin intereses).
- Resumí los créditos por propósito con una tabla dinámica.

![Tabla limpia en Excel](images/TablaExcelLimpia.PNG)

![Tabla dinámica](images/TablaDinamica.PNG)

### 2. SQL (MySQL): consultas

- Cargué los datos y validé el total de filas y montos.
- Agrupé por propósito, edad, sexo y vivienda.
- Usé funciones de ventana para hallar los 3 créditos más altos por propósito.

**Análisis por propósito**

![Análisis por propósito](images/sql_analisisPorProp.PNG)

**Perfil por edad y sexo**

![Perfil por edad y sexo](images/sql_perfilPorEdad.PNG)

**Vivienda**

![Vivienda](images/sql_vivienda.PNG)

**Top 3 por propósito (parte 1)**

![Top 3 por propósito (parte 1)](images/sql_3creditosmasAltosporProposito1.PNG)

**Top 3 por propósito (parte 2)**

![Top 3 por propósito (parte 2)](images/sql_3creditosmasAltosporProposito2.PNG)

### 3. Python: análisis exploratorio y segmentación

Usé pandas, matplotlib, seaborn y scikit-learn.

**Distribuciones**

La mayoría tiene entre 20 y 40 años. Los montos son muy asimétricos y los plazos se concentran en 12 y 24 meses.

![Distribuciones](images/distribuciones.png)

**Monto y plazo**

A mayor plazo, mayor monto en general.

![Monto y plazo](images/monto_plazo.png)

**Propósito**

Auto es el propósito más frecuente; `vacation/others` tiene el monto mediano más alto, con solo 12 casos.

![Propósito](images/proposito.png)

**Cuentas**

En ahorros predomina `little` (603). En cuenta corriente hay 394 registros sin información.

![Cuentas](images/cuentas.png)

**Propósito por edad**

De 19 a 25 años lidera radio/TV (33.7 %); en los demás grupos lidera auto.

![Propósito por edad](images/proposito_edad.png)

**Método del codo**

La mejora se reduce a partir de 3 grupos, así que usé K-means con 3.

![Método del codo](images/codo.png)

**Segmentos**

Los grupos se diferencian por edad y monto; el modelo también usa el plazo.

![Segmentos](images/segmentos.png)

### 4. Power BI: dashboard

Dos páginas con medidas DAX, segmentadores y visuales interactivos.

**Resumen**

![Resumen](images/dashboard_resumen.PNG)

**Segmentación de clientes**

![Segmentos](images/dashboard_segmentos.PNG)

## Principales hallazgos

- Auto, radio/TV y muebles suman el 79.8 % de los créditos.
- El monto mediano es de 2320 DM y el plazo mediano, de 18 meses.
- A mayor plazo, mayor monto (correlación de 0.62).
- El 71.3 % de los solicitantes tiene vivienda propia.
- `vacation/others` tiene el monto promedio más alto (8209 DM), aunque son solo 12 casos.

## Segmentos de clientes

| Segmento | Clientes | Edad mediana | Monto mediano (DM) | Plazo mediano (meses) |
|---|---|---|---|---|
| Jóvenes, crédito pequeño | 516 | 29 | 1665 | 15 |
| Crédito alto y largo plazo | 285 | 32 | 5848 | 36 |
| Mayores, crédito pequeño | 199 | 50 | 1750 | 12 |

## Estructura

```
data/      datos originales, limpios y segmentados
excel/     libro de limpieza
sql/       consultas
python/    notebook de análisis
powerbi/   dashboard
images/    gráficos y capturas
```

## Cómo reproducirlo

```
pip install pandas numpy matplotlib seaborn scikit-learn notebook
```

Luego ejecuta `python/eda.ipynb`.
