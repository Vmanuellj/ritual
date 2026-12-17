# ritual. · Identidad visual

> Siempre hay una silla.
> administra tu negocio, donde estés

Guía visual completa: abre `brand/index.html` en el navegador.

## Posicionamiento

Para dueños de negocios pequeños que hoy llevan todo entre libretas, WhatsApp y hojas de cálculo, **ritual.** es el lugar donde se administra el negocio completo (ventas, citas, clientes y dinero) desde el celular o la computadora. A diferencia de los sistemas complicados o de la libreta, ritual. se aprende en minutos y se adapta al tipo de negocio desde el primer día.

**La idea:** la R es una silla. La silla es donde te sientas a trabajar, a atender a un cliente o a hacer las cuentas del día: tu lugar. ritual. es ese lugar para tu negocio, y siempre está ahí.

**Personalidad:** cercana, ordenada y tranquila.

## Símbolo: R · silla

- Respaldo, asiento y dos patas. El respaldo y la pata delantera se curvan; la pata trasera y el asiento son rectos.
- Todos los trazos miden lo mismo: 25 unidades en una retícula de 163 × 183.
- Trazado (SVG, `viewBox="0 0 163 183"`):
  `M0 80C0 62 40 58 94 55C120 52 134 35 134 0H160C160 55 140 80 116 80L163 183H138L94 80H54Q25 80 25 102V183H0Z`
- Área de respeto: el ancho de una pata (25 u) alrededor.
- Tamaño mínimo: 16 px de alto en pantalla, 5 mm impreso.
- Siempre de un solo color: blanco, negro o azul.

Archivos: `r-silla.svg` (negro), `r-silla-blanco.svg`, `app-icon.svg`.

## Logotipo

- La R-silla reemplaza la "r"; "itual" va en **Outfit Medium**, interletrado cerrado (-0.04 em).
- La silla mide 0.72 veces el tamaño de la letra, igual que la altura de la "l", y se apoya en la misma línea base.
- En texto corrido se escribe **ritual.**: en minúscula y con punto.
- `wordmark.svg` usa la fuente Outfit en vivo; para imprenta, conviértelo a curvas en Figma o Illustrator.

## Icono de app

Fondo azul #0067FF, esquinas al 22 %, R-silla blanca al centro (un poco abajo del centro óptico).

## Color

| Nombre | HEX | RGB | Uso | Contraste |
|---|---|---|---|---|
| Azul | `#0067FF` | 0 103 255 | Acción principal, enlaces, icono | Blanco encima 4.8:1 (AA) |
| Negro | `#080B0C` | 8 11 12 | Texto, fondos oscuros | Blanco encima 19:1 (AAA) |
| Blanco | `#F9F9F9` | 249 249 249 | Fondo claro, texto sobre azul/negro | — |
| Lima | `#C8F25A` | 200 242 90 | Acento: logros, "Pagado", metas | Negro encima 15:1 (AAA) |
| Azul claro | `#3D8BFF` | 61 139 255 | Texto y bordes azules en modo oscuro | Sobre negro 6:1 (AA) |

- Proporción: blanco 55, negro 30, azul 12, lima 3.
- Neutros: `#F9F9F9 #EFF0F1 #DDDFE1 #9AA0A4 #5D6468 #1C2124 #111517 #080B0C`.
- Estados: listo `#16A34A`, aviso `#F59E0B`, error `#E5484D`, info = azul.
- Nunca: degradados en el logo, azul sobre lima, la lima como color de texto sobre blanco.

## Tipografía

- **Outfit** (marca, títulos, números grandes): 300, 400, 500.
- **Inter** (texto de la app, tablas, formularios): 400, 500, 600.
- Ambas de Google Fonts, licencia OFL (uso comercial libre).
- Escala 1.25: 12 · 14 · 16 · 20 · 25 · 31 · 39 · 49 px.

## Espaciado y forma

- Espaciado en múltiplos de 4: 4 · 8 · 12 · 16 · 24 · 32 · 48 · 64 · 96.
- Radios redondeados, como las curvas de la silla: 6 · 10 · 16 · 24.
- Iconos de línea de una sola familia (los actuales de la app, estilo Lucide).

## Cómo hablamos

1. **Claro antes que técnico:** "lo que te deben", no "cuentas por cobrar".
2. **Tranquilo antes que urgente:** sin alarmas ni exclamaciones; si algo falla, qué pasó y qué hacer.
3. **De tú, siempre**, en frases cortas.

**Sí:** tu negocio, vender, cobrar, lo que te deben, corte de caja, citas, listo, donde estés, en orden, a la mano.
**No:** solución integral, disruptivo, potencia, sinergia, cuentas por cobrar, usuario, transacción, ¡¡increíble!!, error fatal, ecosistema.

| Contexto | Antes | Después |
|---|---|---|
| Sitio web | La solución integral que potencia la gestión de tu negocio. | Ventas, citas y dinero de tu negocio, en un solo lugar. Siempre hay una silla. |
| Bienvenida | ¡Felicidades! Tu cuenta ha sido creada exitosamente. | Listo, ya tienes tu lugar. Cuéntanos qué tipo de negocio tienes y te mostramos solo lo que te sirve. |
| Error | Error 500: no se pudo procesar la transacción. | No se pudo guardar la venta en la nube. Ya quedó en tu dispositivo y se sube sola cuando vuelva el internet. |

## En la app

- Modo oscuro por defecto.
- Una sola acción azul por pantalla (Vender, Cobrar, Nueva cita).
- La lima solo cuando algo sale bien: "Pagado", meta cumplida, "+18 % vs ayer".

Tokens listos para usar: `brand/tokens.css`.
