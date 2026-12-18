# Evidence: sources, folder, log

## One folder

Work inside a single private folder the user names (mode 700). Do not read
across their home directory or their downloads. Copy in what the case needs.

```
ESTADO.md                 the case log
AAAA/                     per fiscal year: receipts, payslips, drafts, proofs
709-presentados/          filed forms and annexes, by order number
notificaciones/           everything from the Buzón, original file names
sustento-<carta>/         numbered by the carta's items
expediente-<tramite>/     the built package and its build script
```

Keep the original file names of SUNAT and bank downloads. Organise with
folders.

## The log

`ESTADO.md` is what lets the work resume next week or in another session.

- Goals at the top, in money, with the date they were fixed.
- Rule line: nothing filed or paid without the user's yes.
- Done: each act with order number, timestamp, amount, proof path.
- Pending: numbered, each with what blocks it.
- Answers the user gave, dated. They are evidence of why a figure is what it
  is.
- How: the navigation that worked, in one line each.

Update it after every official act, before anything else.

## Where documents come from

In order of weight with a reviewer:

| Need | Source |
|---|---|
| What payers declared | SOL, Consulta de Contribuciones y Retenciones |
| Receipts | SOL, PDF and XML of each recibo por honorarios |
| Filed returns | Renta Anual and Consulta general, the form and its annexes |
| Money received | bank statements, whole months, every account |
| A single transfer | the bank's constancia de operación |
| Payslips, liquidación | the employer; else the person's mail |
| Contracts, deliverables | the person's mail and files |
| Quinta history when the employer is gone | AFP statement, EsSalud records |

Employers close. When one is defunct, stop asking it and use SOL, the AFP and
the banks. A statement older than the bank's online window is requested at a
branch; ask the user early, it takes days.

Mail search: use an app password from a secret manager, read-only IMAP, ASCII
search terms, and download attachments into an inbox folder to sort later.
Tell the user to revoke the app password when the case closes.

## Matching receipts to money

Build one table per year. It is annex item 4 and the backbone of the case.

| Column | From |
|---|---|
| Receipt number, date, payer | SOL |
| Gross, retention, net | the receipt |
| Date and amount credited | bank statement |
| Account and reference text | bank statement |
| Note | fee difference, instalments, transfer between own accounts |

- A credit a little under the net is usually an interbank fee. Say so.
- Money that lands in one bank and moves to another: show both statements.
- Totals per year must equal casilla 107 and 130, and the consulta of what
  payers declared. When all three agree, say it in the escrito.
- Anything unmatched goes in the table as unmatched, with the question asked
  to the user. Do not drop it.

## Proof of an act

For each filing or payment keep: the official constancia PDF, the page text,
a screenshot, and a later consulta showing the result. A constancia shown on
screen and not saved is lost when the session expires.

## Closing

- Final escrito, annexes, constancias and the log go to the user's long-term
  storage.
- The local folder can then be deleted by the user.
- Revoke temporary credentials.
