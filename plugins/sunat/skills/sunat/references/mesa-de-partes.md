# Mesa de Partes Virtual and the document package

The step where a correct case is lost. A submission was once registered saying
it attached a compressed file while the expediente held no file at all. The
refund was denied for it.

Limits below come from SUNAT's guidance page, read in December 2026. Read the
limits printed on the form itself on the day; they win.

## Limits

- PDF files.
- Up to 10 files per submission.
- Up to 10 MB each.
- **No zip**, unless the carta being answered orders it for a specific format
  (spreadsheets or text). When it does, still send the PDFs uncompressed and
  say so in the escrito.

## Shape of the package

One PDF per annex, plus the escrito. Not one giant file, not sixty small ones.

```
00-escrito.pdf
1-A-profesion.pdf
1-B-contratos-y-prestacion.pdf
1-C-analisis-liquidacion.pdf        analysis + the filed 709s
1-D-recibos-por-honorarios.pdf      detail table + every receipt
1-E1-medios-de-pago-AAAA.pdf        split by year to stay under the size cap
1-E2-medios-de-pago-AAAA.pdf
1-F-boletas-liquidacion-retenciones.pdf
1-G-carta-y-resolucion.pdf          what SUNAT itself sent
```

- ASCII file names, no spaces. The annex code leads so the list sorts.
- Inside an annex, order by date. Put the summary page first.
- Screenshots become PDF pages. Text tables are typeset in a monospace font,
  landscape, so columns hold.
- Bank statements go in whole, not cropped. Do not redact; the reviewer needs
  the account holder and the credit on the same page.
- Keep the build as a script next to the sources. The escrito is rebuilt once
  the 1649 numbers exist.

Tools that do it: `pdfunite` (poppler) to merge, `img2pdf` for images,
`typst` or any typesetter for the escrito and tables.

## Check before sending

```sh
ls *.pdf | wc -l                                  # at most 10
find . -maxdepth 1 -name '*.pdf' -size +10M       # must print nothing
for f in *.pdf; do pdfinfo "$f" >/dev/null || echo "BROKEN $f"; done
```

Then open pages from each file and look at them. A merge can succeed with
warnings and still drop a page; a source with a damaged cross-reference table
is the usual cause. Compare page counts against the sum of the sources.

## Sending

1. Get the user's yes for this submission, after listing the files.
2. Pick the procedure type the carta or the escrito calls for and fill
   "Asunto" as the carta instructs (expediente, form numbers, auditor).
3. Attach the files. Before the final button, read the attachment list on the
   page and count it.
4. Submit. Save the cargo.
5. **Read the cargo.** It must list every file by name. If it lists fewer, or
   none, the submission is incomplete: tell the user now and send again the
   same day.
6. Later, open the expediente electrónico and confirm the documents are in it.

## Order with the 1649

File the 1649 forms first, since the escrito cites their numbers. Rebuild the
escrito, then send the package the same day. If a carta arrives afterwards,
answer it by pointing to the package already sent and attach it again.
