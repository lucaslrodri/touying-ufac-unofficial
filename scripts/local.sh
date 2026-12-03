#!/bin/sh
# Runs on this machine, without Docker, what .github/workflows/tests.yml runs on the CI, and more (act, in
# CONTRIBUTING.md, runs the workflows themselves): the Tytanic suite; the template, the example decks and the deck of the README pictures
# (docs/readme/gallery.typ); the packaging into a temporary folder, which checks the list of published files and the
# version of every import, and that gotpm would publish the same files (the offline part of `package.sh --check`); the
# templates of the skill (skills/touying-ufac/templates/), with the checker of the skill on them, and the test of the
# checker; the error messages raised at layout (scripts/errors.sh); then that README.md is in step with the decks
# (scripts/readme.sh).
#
# The template, the example decks and the tests that include them import `@preview/touying-ufac-unofficial:<version>`:
# the script runs itself through scripts/with-preview.sh, which links that name to this working copy with gotpm while
# it runs, never in the system's package folder.
#
# Called by .githooks/pre-commit on every commit, once `git config core.hooksPath .githooks` is set; a failure aborts
# the commit and `git commit --no-verify` skips the checks. It checks the working copy, not the index.
set -eu
[ -n "${TOUYING_UFAC_PREVIEW:-}" ] || exec sh "$(dirname "$0")/with-preview.sh" sh "$0" "$@"
cd "$(dirname "$0")/.."

fail() {
  echo "error: $*" >&2
  exit 1
}

command -v tt > /dev/null || fail "tt (Tytanic) is not installed"
command -v typst > /dev/null || fail "typst is not installed"
command -v gotpm > /dev/null || fail "gotpm is not installed"
command -v python3 > /dev/null || fail "python3 is not installed (the checker of the skill)"
command -v pdftotext > /dev/null && command -v pdfinfo > /dev/null ||
  fail "pdftotext and pdfinfo (Poppler) are not installed (the checker of the skill)"

# As the CI (only fonts/ and the embedded fonts) when scripts/fonts.sh has downloaded fonts/, else the installed fonts.
if [ -d fonts ]; then
  tt_fonts="--font-path fonts"
  typst_fonts="--font-path fonts --ignore-system-fonts"
else
  tt_fonts="--use-system-fonts"
  typst_fonts=""
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

tt run $tt_fonts --no-fail-fast
for deck in template/main.typ example/*.typ docs/readme/gallery.typ; do
  typst compile $typst_fonts "$deck" "$tmp/$(basename "$(dirname "$deck")")-$(basename "$deck" .typ).pdf"
done
out=$(sh scripts/package.sh "$tmp/dist")
# gotpm publishes what the `exclude` of typst.toml and .gitignore leave: the same files as package.sh
gotpm install --install-dir "$tmp/gotpm" > /dev/null
find "$tmp/gotpm" -name .DS_Store -delete
diff -rq "$out" "$tmp/gotpm" >&2 || fail "gotpm would publish other files than scripts/package.sh: align the \`exclude\` of typst.toml"
# the templates of the skill, each compiled with its folder as the root, where the absolute paths of its files start
# (/data/soc.csv, /header.typ): a course folder in aula/, a deck folder in academico/ and circuitos/
templates=skills/touying-ufac/templates
for f in aula/slide-01/slide-01.typ academico/deck.typ circuitos/circuitos-zap.typ; do
  typst compile $typst_fonts --root "$templates/${f%%/*}" "$templates/$f" "$tmp/skill-${f%%/*}.pdf" ||
    fail "$templates/$f does not compile"
done
# the checker of the skill passes the templates of its two modes with nothing to review, and its own test
checker=skills/touying-ufac/scripts/verificar_deck.py
python3 -B "$checker" --modo aula --sem-compilar --falhar-em revisar --root "$templates/aula" "$templates/aula/slide-01" \
  "$tmp/skill-aula.pdf" > "$tmp/checker.txt" || { cat "$tmp/checker.txt" >&2; fail "the checker finds something in $templates/aula"; }
python3 -B "$checker" --modo academico --sem-compilar --falhar-em revisar "$templates/academico" "$tmp/skill-academico.pdf" \
  > "$tmp/checker.txt" || { cat "$tmp/checker.txt" >&2; fail "the checker finds something in $templates/academico"; }
python3 -B skills/touying-ufac/scripts/testar_verificador.py
sh scripts/errors.sh
sh scripts/readme.sh --check

echo "local checks passed"
