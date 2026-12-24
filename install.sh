#!/usr/bin/env bash
set -euo pipefail

REPO="FAAB-EXPERT/menos-eugene-app"
API_URL="https://api.github.com/repos/${REPO}/releases/latest"
OS="$(uname -s)"
ARCH="$(uname -m)"

echo "==> Installation de Menos-Eugène (${OS} / ${ARCH})..."

RELEASE_JSON="$(curl -fsSL -H "Accept: application/vnd.github+json" "${API_URL}")"

pick_asset_url() {
  local pattern="$1"
  printf '%s' "${RELEASE_JSON}" \
    | grep -oE '"browser_download_url":\s*"[^"]+"' \
    | sed -E 's/"browser_download_url":\s*"([^"]+)"/\1/' \
    | grep -iE "${pattern}" \
    | head -n 1 || true
}

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "${TMP_DIR}"' EXIT

SUMS_URL="$(pick_asset_url 'SHA256SUMS\.txt$')"
verify_sha256() {
  local file_path="$1"
  local file_name
  file_name="$(basename "${file_path}")"
  if [[ -n "${SUMS_URL}" ]]; then
    curl -fsSL "${SUMS_URL}" -o "${TMP_DIR}/SHA256SUMS.txt" || return 0
    local expected
    expected="$(grep -F " ${file_name}" "${TMP_DIR}/SHA256SUMS.txt" | awk '{print $1}' | head -n 1 || true)"
    if [[ -n "${expected}" ]]; then
      local actual
      if command -v shasum >/dev/null 2>&1; then
        actual="$(shasum -a 256 "${file_path}" | awk '{print $1}')"
      else
        actual="$(sha256sum "${file_path}" | awk '{print $1}')"
      fi
      if [[ "${actual}" != "${expected}" ]]; then
        echo "ERREUR : empreinte SHA-256 invalide pour ${file_name}" >&2
        exit 1
      fi
      echo "✓ Intégrité SHA-256 vérifiée (${file_name})"
    fi
  fi
}

if [[ "${OS}" == "Darwin" ]]; then
  if [[ "${ARCH}" == "arm64" ]]; then
    ZIP_URL="$(pick_asset_url 'macos-silicon\.app\.zip$')"
    DMG_URL="$(pick_asset_url 'aarch64\.dmg$')"
  else
    ZIP_URL="$(pick_asset_url 'macos-intel\.app\.zip$')"
    DMG_URL="$(pick_asset_url 'x64\.dmg$')"
  fi

  DEST="/Applications/Menos-Eugène.app"
  if [[ -n "${ZIP_URL}" ]]; then
    OUT_FILE="${TMP_DIR}/$(basename "${ZIP_URL}")"
    echo "==> Téléchargement : ${ZIP_URL}"
    curl -fL --progress-bar "${ZIP_URL}" -o "${OUT_FILE}"
    verify_sha256 "${OUT_FILE}"
    EXTRACT_DIR="${TMP_DIR}/extract"
    mkdir -p "${EXTRACT_DIR}"
    ditto -x -k "${OUT_FILE}" "${EXTRACT_DIR}"
    APP_SRC="$(find "${EXTRACT_DIR}" -maxdepth 2 -name '*.app' | head -n 1)"
  elif [[ -n "${DMG_URL}" ]]; then
    OUT_FILE="${TMP_DIR}/$(basename "${DMG_URL}")"
    echo "==> Téléchargement : ${DMG_URL}"
    curl -fL --progress-bar "${DMG_URL}" -o "${OUT_FILE}"
    verify_sha256 "${OUT_FILE}"
    MNT="${TMP_DIR}/mnt"
    mkdir -p "${MNT}"
    hdiutil attach -nobrowse -quiet -mountpoint "${MNT}" "${OUT_FILE}"
    APP_SRC="$(find "${MNT}" -maxdepth 1 -name '*.app' | head -n 1)"
  else
    echo "ERREUR : aucun paquet macOS trouvé dans la dernière Release." >&2
    exit 1
  fi

  pkill -f menos-eugene 2>/dev/null || true
  rm -rf "/Applications/menos-eugene.app" "${DEST}"
  ditto "${APP_SRC}" "${DEST}"
  if [[ -d "${TMP_DIR}/mnt" ]]; then
    hdiutil detach -quiet "${TMP_DIR}/mnt" || true
  fi
  xattr -cr "${DEST}" 2>/dev/null || true
  LSREG="/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister"
  if [[ -x "${LSREG}" ]]; then
    "${LSREG}" -f "${DEST}" >/dev/null 2>&1 || true
  fi
  echo "✓ Menos-Eugène installé sans quarantaine dans ${DEST}"
  echo "  Lancement : open -a 'Menos-Eugène'"

elif [[ "${OS}" == "Linux" ]]; then
  APPIMAGE_URL="$(pick_asset_url '\.AppImage$')"
  if [[ -z "${APPIMAGE_URL}" ]]; then
    echo "ERREUR : aucun AppImage trouvé dans la dernière Release." >&2
    exit 1
  fi
  mkdir -p "${HOME}/.local/bin"
  OUT_FILE="${HOME}/.local/bin/menos-eugene"
  echo "==> Téléchargement : ${APPIMAGE_URL}"
  curl -fL --progress-bar "${APPIMAGE_URL}" -o "${OUT_FILE}"
  verify_sha256 "${OUT_FILE}"
  chmod +x "${OUT_FILE}"
  echo "✓ Menos-Eugène installé dans ${OUT_FILE}"
else
  echo "OS non pris en charge par install.sh (${OS}). Sur Windows, utilisez install.ps1." >&2
  exit 1
fi
