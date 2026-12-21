#!/usr/bin/env bash
set -euo pipefail

# Kullanım: ./release.sh v1.0.0  (veya ./release.sh 1.0.0)
if [ $# -lt 1 ]; then
  echo "Kullanım: $0 <sürüm-numarası> (örnek: v1.0.0)"
  exit 1
fi

RAW_VERSION="$1"
if [[ "$RAW_VERSION" == v* ]]; then
  VERSION="$RAW_VERSION"
else
  VERSION="v$RAW_VERSION"
fi

NOTES_FILE="SURUM_NOTLARI.md"
if [ ! -f "$NOTES_FILE" ]; then
  echo "Hata: $NOTES_FILE bulunamadı."
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "Hata: GitHub CLI (gh) kurulu değil. Kurmak için: brew install gh"
  exit 1
fi

# İlgili sürümün notlarını SURUM_NOTLARI.md içinden ayıkla; bulunamazsa en üstteki sürüm bölümünü al
TMP_NOTES="$(mktemp)"
trap 'rm -f "$TMP_NOTES"' EXIT

awk -v ver="$VERSION" '
  $0 ~ "^## " ver "([[:space:]]|$)" { found=1; print; next }
  found && /^## / { exit }
  found { print }
' "$NOTES_FILE" > "$TMP_NOTES"

if [ ! -s "$TMP_NOTES" ]; then
  echo "Uyarı: $NOTES_FILE içinde '$VERSION' başlığı bulunamadı, en son sürüm notu kullanılacak."
  awk '
    /^## / { if (found) exit; found=1 }
    found { print }
  ' "$NOTES_FILE" > "$TMP_NOTES"
fi

CURRENT_BRANCH="$(git rev-parse --abbrev-ref HEAD)"

# Değişiklik varsa commit et
if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -m "chore(release): $VERSION"
fi

# Tag yoksa oluştur
if ! git rev-parse "$VERSION" >/dev/null 2>&1; then
  git tag -a "$VERSION" -m "Release $VERSION"
fi

git push origin "$CURRENT_BRANCH"
git push origin "$VERSION"

# GitHub Release oluştur
gh release create "$VERSION" \
  --title "$VERSION" \
  --notes-file "$TMP_NOTES"

echo "Başarılı: $VERSION sürümü GitHub Releases'a gönderildi."
