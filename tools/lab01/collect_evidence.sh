#!/bin/sh
# collect_evidence.sh - gathers the missing Lab01 evidence (MobileLinuxToolkit, F128191).
# Run from the project root on each platform:
#     sh tools/lab01/collect_evidence.sh
# Output: logs/lab01/<platform>/  (platform = ish | macos | linux)
# Nothing in src/, tests/, results/ is modified. Builds go to build/lab01/.
set -u
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
cd "$ROOT" || exit 1
[ -f src/c/kernel.c ] || { echo "run from the MobileLinuxToolkit project" >&2; exit 1; }

case "$(uname -s)" in
  Darwin) PLAT=macos ;;
  *) case "$(uname -r)" in *ish*) PLAT=ish ;; *) PLAT=linux ;; esac ;;
esac
OUT="logs/lab01/$PLAT"
B="build/lab01"
mkdir -p "$OUT" "$B"
CC=${CC:-cc}
CFLAGS="-std=c11 -Wall -Wextra -Wpedantic -O2"

have() { command -v "$1" >/dev/null 2>&1; }
run() { echo "\$ $*"; "$@" 2>&1; echo "[exit=$?]"; echo; }
hexd() {
  if have xxd; then xxd "$@"
  elif have hexdump; then hexdump -C "$@"
  else od -A x -t x1 "$@"; fi
}
hextool() { if have xxd; then echo xxd; elif have hexdump; then echo "hexdump -C"; else echo "od -A x -t x1"; fi; }

echo "platform=$PLAT  output=$OUT"

# ---------- 1. environment ----------
{
  echo "platform=$PLAT"
  echo "uname=$(uname -s) $(uname -r) $(uname -m)"
  echo "cc=$($CC --version 2>&1 | head -n 1)"
  echo "bash=$(bash --version 2>&1 | head -n 1)"
  if have cobc; then echo "cobc=$(cobc --version 2>&1 | head -n 1)"; else echo "cobc=unavailable"; fi
  echo "hex_tool=$(hextool)"
  echo "date_utc=$(date -u '+%Y-%m-%d %H:%M:%S')"
} > "$OUT/env.txt"

# ---------- 2. separate compilation and linking ----------
{
  echo "=== 1. Compile each source file to an object file (-c) ==="
  run $CC $CFLAGS -c src/c/kernel.c -o $B/kernel.o
  run $CC $CFLAGS -c src/c/main.c -o $B/main.o
  echo "=== 2. Object file types ==="
  have file && run file $B/kernel.o $B/main.o
  echo "=== 3. Symbol tables (T = defined code, U = undefined, needs linking) ==="
  run nm $B/kernel.o
  echo "\$ nm $B/main.o | grep compute_kernel"
  nm $B/main.o 2>&1 | grep compute_kernel; echo
  echo "=== 4. Link the object files into an executable ==="
  run $CC $B/main.o $B/kernel.o -o $B/app
  have file && run file $B/app
  have size && run size $B/kernel.o $B/main.o $B/app
  echo "=== 5. Linker error demonstration: main.o without kernel.o (expected to FAIL) ==="
  run $CC $B/main.o -o $B/app_missing_kernel
  echo "=== 6. Type check through kernel.h: wrong argument type (diagnostic expected) ==="
  printf '#include "kernel.h"\nint main(void){ return (int)compute_kernel("x"); }\n' > $B/type_error.c
  run $CC $CFLAGS -Isrc/c -c $B/type_error.c -o $B/type_error.o
  echo "=== 7. Run the linked program (N=5) ==="
  printf '%s\n' "\$ printf '5\\nn\\n' | ./$B/app"
  printf '5\nn\n' | "./$B/app" 2>&1; echo
} > "$OUT/separate_compilation.txt"

# ---------- 2b. kernel assembly at -O0 / -O2 (loop kept or replaced?) ----------
$CC -std=c11 -O0 -S src/c/kernel.c -o "$OUT/kernel_O0.s" 2>"$OUT/kernel_asm_err.txt"
$CC -std=c11 -O2 -S src/c/kernel.c -o "$OUT/kernel_O2.s" 2>>"$OUT/kernel_asm_err.txt"
[ -s "$OUT/kernel_asm_err.txt" ] || rm -f "$OUT/kernel_asm_err.txt"

# ---------- 3. hex: ELF/Mach-O header, binary vs text ----------
if [ -x "$B/app" ]; then
  {
    echo "\$ $(hextool) (first 64 bytes of $B/app)"
    hexd "$B/app" | head -n 4
    echo
    if have readelf; then echo "\$ readelf -h $B/app"; readelf -h "$B/app" 2>&1 | head -n 20
    elif have otool; then echo "\$ otool -h $B/app"; otool -h "$B/app" 2>&1; fi
  } > "$OUT/hex_header.txt"
  {
    run $CC $CFLAGS -Isrc/c tools/lab01/write_u64.c $B/kernel.o -o $B/write_u64
    echo "\$ ./$B/write_u64 $B/sum.bin $B/sum.txt"
    "./$B/write_u64" "$B/sum.bin" "$B/sum.txt" 2>&1; echo
    echo "byte counts:"
    echo "sum.bin=$(wc -c < "$B/sum.bin" | tr -d ' ') bytes"
    echo "sum.txt=$(wc -c < "$B/sum.txt" | tr -d ' ') bytes"; echo
    echo "\$ $(hextool) $B/sum.bin   (binary uint64_t)"
    hexd "$B/sum.bin"; echo
    echo "\$ $(hextool) $B/sum.txt   (decimal ASCII text)"
    hexd "$B/sum.txt"
  } > "$OUT/hex_sum.txt"
fi

# ---------- 4. three ways to run the Bash kernel ----------
bash tools/lab01/bash_ways.sh 1000 5 > "$OUT/bash_ways.txt" 2>&1
# LaTeX rows: way & mean & min & max (microseconds); empty if timing unsupported
awk -F, '$1 ~ /^[123]_/ { w=substr($1,1,1); n[w]++; s[w]+=$3;
           if (!(w in mn) || $3<mn[w]) mn[w]=$3; if ($3>mx[w]) mx[w]=$3 }
         END { for (w=1; w<=3; w++) if (n[w]) printf "%d & %.0f & %d & %d \\\\\n", w, s[w]/n[w], mn[w], mx[w] }' \
  "$OUT/bash_ways.txt" > "$OUT/bash_ways_table.tex"

# ---------- 5. hand-check values N=1,2,5,10 in all languages ----------
COB=""
if have cobc; then
  if cobc -x -free -o "$B/cobol_app" src/cobol/main.cob src/cobol/kernel.cob > "$OUT/cobol_build.txt" 2>&1; then
    COB="$B/cobol_app"
  fi
fi
csv="$OUT/checks.csv"; tex="$OUT/checks_table.tex"
echo "N,expected,bash,c,cobol,status" > "$csv"; : > "$tex"
for n in 1 2 5 10; do
  exp=$((n * (n - 1) / 2))
  rb=$(bash -c '. src/bash/kernel.sh; compute_kernel "$1"; echo "$KERNEL_RESULT"' _ "$n")
  rc=$(printf '%s\nn\n' "$n" | "./$B/app" 2>/dev/null | sed -n 's/^Computed sum: //p')
  if [ -n "$COB" ]; then rco=$(printf '%s\nn\n' "$n" | "./$COB" 2>/dev/null | sed -n 's/^Computed sum: //p'); else rco="n/a"; fi
  st=PASS
  [ "$rb" = "$exp" ] || st=FAIL
  [ "$rc" = "$exp" ] || st=FAIL
  [ "$rco" = "n/a" ] || [ "$rco" = "$exp" ] || st=FAIL
  echo "$n,$exp,${rb:-ERROR},${rc:-ERROR},${rco:-ERROR},$st" >> "$csv"
  [ "$rco" = "n/a" ] && rco_tex="--" || rco_tex="${rco:-ERROR}"
  printf '%s & %s & %s & %s & %s & %s \\\\\n' "$n" "$exp" "${rb:-ERROR}" "${rc:-ERROR}" "$rco_tex" "$st" >> "$tex"
done

# ---------- 6. interactive integration tests (per language) ----------
if [ -x "$B/app" ]; then
  BASH_BIN=bash C_APP="./$B/app" COBOL_APP="./${COB:-build/lab01/cobol_unavailable}" \
    bash tests/integration/test_interactive.sh > "$OUT/integration_full.txt" 2>&1
  awk '/Interactive Tests$/ {lang=$1} /^PASS:/ {p[lang]++} /^FAIL:/ {f[lang]++}
       END {for (l in p) printf "%s,passed=%d,failed=%d\n", l, p[l], f[l]+0;
            for (l in f) if (!(l in p)) printf "%s,passed=0,failed=%d\n", l, f[l]}' \
    "$OUT/integration_full.txt" | sort > "$OUT/integration_summary.txt"
  awk -F'[,=]' '$1=="Bash" || $1=="C" {t+=$3} END {printf "%d", t+0}' \
    "$OUT/integration_summary.txt" > "$OUT/integration_bash_c_passed.txt"
fi

echo "done. Files:"; ls -1 "$OUT"
cat "$csv"
cat "$OUT/integration_summary.txt" 2>/dev/null
