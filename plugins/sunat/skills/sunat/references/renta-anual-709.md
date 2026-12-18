# Annual return: Formulario Virtual 709

Scope: rentas de trabajo. Cuarta categoría (recibos por honorarios) and quinta
(payroll). Observed for fiscal years 2023 to 2025.

## Casillas that matter

Numbers as printed on the form. Confirm them on the form of the year you file.

| Casilla | Meaning |
|---|---|
| 107 | Renta bruta de cuarta categoría |
| 507 | Deducción del 20 % on cuarta |
| 509 | Renta neta de cuarta |
| 111 | Renta de quinta categoría |
| 510 | Total cuarta + quinta |
| 511 | Deducción de 7 UIT |
| 514 | Deducción adicional, up to 3 UIT, from gastos deducibles |
| 522 | Deducción por ITF |
| 517 | Renta neta imponible del trabajo |
| 120 | Impuesto, by the progressive scale |
| 127 | Pagos a cuenta directos de cuarta |
| 130 | Retenciones de cuarta |
| 131 | Retenciones de quinta |
| 141 | Saldo a favor del contribuyente |

## The deduction platform comes first

Casilla 514 is fed by vouchers SUNAT already collected. See them before the
form (how to get there: [portal.md](portal.md)).

For every category the year offers, record two numbers: vouchers and amount
that counts. Then three questions:

- Is anything here not theirs, from another year, or oddly large?
- Is anything they paid absent? A landlord who never declared the rent is the
  classic. Report what the platform allows; make no promise.
- What ceiling does the page print for the additional deduction?

Platform total and casilla 514 must agree. A gap is a finding.

## Why a refund appears

A payer withholds 8 % on each receipt without applying the 20 % deduction or
the 7 UIT. The annual computation applies both. Someone paid mostly by receipts
therefore often has withholdings above the annual tax. That difference is the
saldo a favor. Be able to explain it in two lines: the refund reviewer asks for
exactly this analysis in writing.

## Review

The form comes precargado. Trace each amount:

1. **107 and 130** against the receipts issued and against Consulta de
   Contribuciones y Retenciones, payer by payer. Then against bank credits.
2. **111 and 131** against payslips, the liquidación and the same consulta.
3. **514** against the gastos deducibles platform for that year. Only
   electronic vouchers issued to the person's DNI or RUC count.
4. The result: saldo a favor, tax due, or zero.

Mismatches seen in practice:

- **A receipt issued but never collected.** Cuarta categoría is taxed when
  received (criterio de lo percibido). A receipt marked "al crédito" with no
  payment registered, and no matching bank credit, is not income of that year.
  Removing it lowers 107 and the tax. It needs proof that covers the whole
  period: statements of every account the person had, and the reason no other
  account exists. Get the user's confirmation; this changes a precargado value.
- **A receipt collected in a later year.** It belongs to the year it was paid.
- **Reverted receipts.** They do not count. List them so the reviewer sees they
  were considered.
- **Money sent back to the payer** and paid again in instalments. Net it and
  document both legs.
- **A retention on a payslip that payroll later returned** (recomputation at
  termination). The PLAME figure wins unless the user holds proof otherwise.
- **Same company, cuarta then quinta.** A person can move from receipts to
  payroll mid-year. A bank credit after the switch is salary, not a receipt.

## Let the form check itself

Run its validation until it is silent. Touch only what it names, and tell the
user each touch.

## Before filing

Show one summary. Only an unambiguous yes files it; a "hmm" or a question is a
no.

```
Renta anual AAAA
Cuarta (107):        S/ …   Quinta (111): S/ …
Deducciones:         S/ …   (20 %, 7 UIT, adicional, ITF)
Impuesto (120):      S/ …
Retenciones/pagos:   S/ …
Resultado:           saldo a favor S/ …  |  por pagar S/ … + interés S/ …
Changed vs precargado: … (or none)
Risks:               … (fine, late interest, unsupported credit)

Filing is final; a mistake costs a rectificatoria. Go?
```

If the result is tax due, read [pagos-y-multas.md](pagos-y-multas.md) first.
If it is a saldo a favor, the form asks whether to request a refund or carry it
forward. Choosing refund on the form does not file the request; the 1649 does.
See [devolucion-1649.md](devolucion-1649.md).

## After filing

- Save the constancia (número de orden, timestamp, Original or Rectificatoria).
- Download the filed form and its annexes from the constancia page. Later
  procedures ask for the número de orden.
- Confirm the return shows in Consulta general with the same order number.

## Rectifying

A rectificatoria that lowers the tax or raises the saldo a favor takes effect
only after SUNAT's review window, and invites a review. One that raises the tax
takes effect at once and can carry a fine for the figure declared before. Tell
the user which case it is before proposing it. Prefer getting the original
right.
