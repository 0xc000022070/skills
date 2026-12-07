#!/usr/bin/env bash
# usage: go-sizes.sh <module dir> <main package> <out dir>
set -euo pipefail
dir=$1 pkg=$2 out=$3
mkdir -p "$out"
cd "$dir"
go build -trimpath -ldflags="-s -w" -o "$out/bin.stripped" "$pkg"
go build -trimpath -o "$out/bin.full" "$pkg"
go tool nm -size -sort size "$out/bin.full" >"$out/nm.txt"
go list -deps -f '{{.ImportPath}} {{if .Module}}{{.Module.Path}}{{else}}std{{end}}' "$pkg" >"$out/pkg2mod.txt"
awk 'NR == FNR { m[$1] = $2; next }
  $3 ~ /^[Bb]$/ || $4 == "go:func.*" { next }
  {
    name = $4
    sub(/^type:\.(eq|hash)\./, "", name); sub(/^go:(itab|shape)\./, "", name); sub(/^\*/, "", name); sub(/^\(\*?/, "", name)
    best = ""
    for (p in m) if (index(name, p ".") == 1 && length(p) > length(best)) best = p
    mod = best == "" ? "(runtime/other)" : m[best]
    tot[mod] += $2; all += $2
  }
  END { for (k in tot) printf "%d\t%.2f%%\t%s\n", tot[k], 100 * tot[k] / all, k }' \
  "$out/pkg2mod.txt" "$out/nm.txt" | sort -rn >"$out/bymod.tsv"
awk '$3 ~ /^[Bb]$/ && $2 > 65536 { print $2 "\t" $4 }' "$out/nm.txt" >"$out/bss-large.tsv"
awk '{ print $2 }' "$out/pkg2mod.txt" | sort | uniq -c | sort -rn >"$out/pkgcount.txt"
echo "stripped=$(stat -c %s "$out/bin.stripped")"
head -15 "$out/bymod.tsv"
