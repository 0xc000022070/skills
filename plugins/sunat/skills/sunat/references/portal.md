# Getting around the portal

Observed December 2026. Menus and URLs move every year. This is a map, not a
script. When an entry is gone, use the SOL search box ("¿Qué deseas hacer?").
Never build a URL with guessed parameters.

## Two logins

- **SOL** (SUNAT Operaciones en Línea), reached from `sunat.gob.pe`. Consultas,
  recibos, 1649, Buzón.
- **Renta Anual** at `renta.sunat.gob.pe` → Declare → Personas. It has its own
  login and its own session. Being logged in to SOL does not log you in here.

The user types the credentials in both. Sessions expire in minutes when idle.
When a page bounces to login mid-task, stop and ask the user to log in again.
Do not retry in a loop.

## Doors

| To | Go |
|---|---|
| SOL | `sunat.gob.pe`, then Operaciones en Línea. Menu host: `e-menu.sunat.gob.pe`. Credentials: RUC with SOL user, or DNI, plus the Clave |
| Deduction platform | SOL search "gastos". Lives under `ww1.sunat.gob.pe`. Year selector on top, a card per category (count, deductible share), ceiling at the foot, voucher table behind each card |
| 709 | Renta Anual → Personas, pick the year. Tabs run from income to determination; the result is on the last |
| 1649 | SOL search "1649" or "devolución" |
| A past constancia | Consulta de declaraciones y pagos. If a page has no download, capture it whole |

## Which consulta answers which question

| Question | Where | Notes |
|---|---|---|
| What was filed and paid? | Consulto mis declaraciones y pagos → Declaraciones y pagos → Consulta general | Range is at most 6 months. For the annual return pick the ANUAL period type, year to year |
| Is there a debt, a fine, an order to pay? | Valores pendientes / deuda, per period | Check the monthly periods and the annual one (AAAA13). "Sin registros" is the proof; screenshot it |
| Is there coactive collection? | Consulta de expedientes de cobranza coactiva (REC) | Empty is good; save it |
| What did payers declare about me? | Consulta de Contribuciones y Retenciones | Per half-year. Shows cuarta and quinta income and retention by payer RUC and month. This is what SUNAT cross-checks the 709 against |
| Which receipts did I issue? | Recibos por honorarios → Consulta, and Reporte de ingresos de cuarta categoría | Download PDF and XML. Shows reverted receipts and whether a payment was registered |
| What did SUNAT send me? | Buzón SOL → Notificaciones | Cartas, resoluciones, constancias de notificación. Download each PDF |
| What is in a refund file? | Expediente electrónico / consulta de solicitudes de devolución | Lists the carta, the submissions and the resolución |

## Reading the pages

- Much of SOL renders inside iframes. A snapshot of the top document can look
  empty. Read the frame.
- Results tables paginate and export. Prefer the export or the page text over
  reading a screenshot.
- In the 709, the detail behind a casilla opens by clicking the **green box**
  with the amount, not the help button next to it.
- The portal opens native dialogs (confirmations, "sesión por expirar"). Handle
  the dialog or the page stays blocked.
- A period is written AAAAMM. The annual return is AAAA13.
- Save what you read twice: the text (for searching and diffing) and a
  screenshot (for proof). Name files by what they show and the period.
