# Sistema Basado en Conocimiento - Escenario “MARKET”

## Descripción general
Este proyecto implementa un **Sistema Basado en Conocimiento (SBC)** en **CLIPS**, diseñado para analizar **conductas de consumo** y ofrecer **recomendaciones y promociones personalizadas** 
en un escenario de mercado (“Market”).

El sistema simula un entorno comercial con **smartphones, computadoras, accesorios, clientes, órdenes de compra y tarjetas de crédito**, aplicando reglas de negocio para generar:
- Promociones y descuentos específicos.
- Beneficios por tipo de cliente (menudista o mayorista).
- Recomendaciones de compra y actualización de stock.

---

## Componentes principales

### Base de Conocimientos
Contiene los siguientes *templates*:
- `smartphone`
- `computadora`
- `accesorio`
- `cliente`
- `tarjeta`
- `orden`

Cada template define los atributos y hechos base del sistema.

### Reglas de Negocio
Incluye **20 reglas condición-acción (`defrule`)** que determinan:
- Promociones según producto y banco.
- Descuentos por método de pago.
- Ofertas por volumen de compra.
- Recomendaciones automáticas de accesorios.
- Actualización del stock de productos.

### Tipos de Cliente
- **Menudista:** Compra menor o igual a 10 unidades.  
- **Mayorista:** Compra superior a 10 unidades con beneficios adicionales.

---

## Ejecución del Sistema

1. Abre CLIPS 6.4.2  
2. Carga el archivo con el comando:
   ```clips
   (batch "C:/CLIPS/market.clp")
