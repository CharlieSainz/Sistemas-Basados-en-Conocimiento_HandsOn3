; --------------------------------------------------------------
;  SISTEMA BASADO EN CONOCIMIENTO - ESCENARIO MARKET
;  Autor: Carlos Iván Sainz Torres
; --------------------------------------------------------------

(clear)

; --------------------------------------------------------------
;  DEFINICIÓN DE TEMPLATES
; --------------------------------------------------------------

(deftemplate smartphone
   (slot marca)
   (slot modelo)
   (slot color)
   (slot precio)
   (slot stock))

(deftemplate computadora
   (slot marca)
   (slot modelo)
   (slot color)
   (slot precio)
   (slot stock))

(deftemplate accesorio
   (slot tipo)
   (slot marca)
   (slot precio))

(deftemplate cliente
   (slot nombre)
   (slot tipo)) ; menudista o mayorista

(deftemplate tarjeta
   (slot banco)
   (slot grupo)
   (slot exp-date))

(deftemplate orden
   (slot cliente)
   (slot marca-sphone)
   (slot modelo-sphone)
   (slot marca-compu)
   (slot modelo-compu)
   (slot banco)
   (slot grupo)
   (slot pago)
   (slot qty))

; --------------------------------------------------------------
;  HECHOS BASE DE CONOCIMIENTO
; --------------------------------------------------------------

(assert
   (smartphone (marca apple) (modelo iPhone16) (color rojo) (precio 27000) (stock 50))
   (smartphone (marca samsung) (modelo Note21) (color negro) (precio 22000) (stock 40))
   (computadora (marca apple) (modelo MacBookAir) (color gris) (precio 35000) (stock 25))
   (accesorio (tipo funda) (marca apple) (precio 600))
   (accesorio (tipo mica) (marca samsung) (precio 400))
   (cliente (nombre juan) (tipo menudista))
   (cliente (nombre ana) (tipo mayorista))
   (tarjeta (banco bbva) (grupo visa) (exp-date 12-26))
   (tarjeta (banco banamex) (grupo oro) (exp-date 11-25))
)

; --------------------------------------------------------------
;  REGLAS DE NEGOCIO
; --------------------------------------------------------------

(defrule promo-banamex-iphone
   (orden (marca-sphone apple) (modelo-sphone iPhone16) (banco banamex))
   =>
   (printout t "Promoción: 24 meses sin intereses con Banamex al comprar iPhone16." crlf))

(defrule promo-liverpool-samsung
   (orden (marca-sphone samsung) (modelo-sphone Note21) (banco liverpool) (grupo visa))
   =>
   (printout t "Promoción: 12 meses sin intereses con tarjeta Liverpool VISA." crlf))

(defrule combo-apple
   (orden (marca-sphone apple) (modelo-sphone iPhone16)
          (marca-compu apple) (modelo-compu MacBookAir) (pago contado))
   =>
   (printout t "Promoción: $100 en vales por cada $1000 de compra al contado (Apple combo)." crlf))

(defrule descuento-accesorios
   (orden (marca-sphone ?m))
   =>
   (printout t "Descuento: 15% en fundas y micas por la compra de un smartphone." crlf))

(defrule cliente-mayorista
   (orden (qty ?q&:(> ?q 10)) (cliente ?n))
   =>
   (printout t ?n " es cliente MAYORISTA. Aplica descuento por volumen." crlf))

(defrule cliente-menudista
   (orden (qty ?q&:(<= ?q 10)) (cliente ?n))
   =>
   (printout t ?n " es cliente MENUDISTA. Precio regular." crlf))

(defrule descuento-bbva
   (orden (banco bbva))
   =>
   (printout t "Descuento adicional del 5% por pagar con BBVA." crlf))

(defrule promo-macbook-bbva
   (orden (marca-compu apple) (modelo-compu MacBookAir) (banco bbva))
   =>
   (printout t "Oferta: 10% de descuento en MacBook Air con BBVA." crlf))

(defrule combo-samsung
   (orden (marca-sphone samsung) (modelo-sphone Note21))
   =>
   (printout t "Recomendación: funda protectora con 20% de descuento." crlf))

(defrule stock-update
   (orden (modelo-sphone ?m) (qty ?q))
   =>
   (printout t "Actualizando stock del modelo " ?m ": -" ?q " unidades." crlf))

; --------------------------------------------------------------
;  REGLAS ADICIONALES (para completar 20)
; --------------------------------------------------------------

(defrule regalo-accesorio-premium
   (orden (marca-compu apple) (banco banamex))
   =>
   (printout t "Regalo: Accesorio premium Apple al pagar con Banamex." crlf))

(defrule promo-mayorista-bbva
   (orden (qty ?q&:(> ?q 20)) (banco bbva))
   =>
   (printout t "Promo exclusiva: 8% adicional por compras BBVA mayores a 20 unidades." crlf))

(defrule combo-tecno
   (orden (marca-sphone samsung) (marca-compu apple))
   =>
   (printout t "Combo tecnológico: cupón de $500 en próxima compra." crlf))

(defrule vale-clientes-frecuentes
   (orden (cliente ana))
   =>
   (printout t "Cliente frecuente: 3% de reembolso en vales." crlf))

(defrule descuento-micas
   (orden (marca-sphone ?m))
   =>
   (printout t "Agrega una mica con 10% de descuento." crlf))

(defrule promo-nota
   (orden (modelo-sphone Note21))
   =>
   (printout t "Envío gratis del Samsung Note21." crlf))

(defrule pago-contado
   (orden (pago contado))
   =>
   (printout t "Pago al contado: aplica 5% de descuento adicional." crlf))

(defrule garantia-premium
   (orden (marca-sphone apple))
   =>
   (printout t "Incluye garantía extendida AppleCare 1 año." crlf))

(defrule combos
   (orden (marca-sphone apple) (marca-compu apple))
   =>
   (printout t "Combo Apple: cupón de $1000 para próxima compra." crlf))

(defrule stock-bajo
   (smartphone (modelo ?m) (stock ?s&:(< ?s 10)))
   =>
   (printout t "Aviso: El stock del modelo " ?m " es bajo. Considerar reposición." crlf))

; --------------------------------------------------------------
;  EJEMPLO DE EJECUCIÓN 
; --------------------------------------------------------------

(assert (orden (cliente juan) (marca-sphone samsung) (modelo-sphone Note21) (banco banamex) (grupo oro) (pago contado) (qty 5)))
(run)

(printout t "---- Fin de ejecución del sistema MARKET ----" crlf)
