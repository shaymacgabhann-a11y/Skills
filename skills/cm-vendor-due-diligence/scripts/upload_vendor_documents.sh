#!/usr/bin/env bash
# Upload one or more files to a ControlMap client's vendor record.
#
# Usage:
#   SCALEPAD_API_KEY=... bash upload_vendor_documents.sh <client_id> <vendor_code> <file> [file ...]
#
# Environment:
#   SCALEPAD_API_KEY     Required. A ScalePad API key with Compliance Manager or
#                        Super Admin access to the client.
#   SCALEPAD_API_REGION  Optional: us (default), eu, ca or au.
#
# Calls POST /controlmap/v1/clients/{client_id}/vendors/{vendor_code}/documents
# with multipart/form-data (one "file" part per request). Prints one line per
# file and exits non-zero if any upload fails.

set -u

if [ "$#" -lt 3 ]; then
  echo "Usage: SCALEPAD_API_KEY=... bash $0 <client_id> <vendor_code> <file> [file ...]" >&2
  exit 2
fi

if [ -z "${SCALEPAD_API_KEY:-}" ]; then
  echo "SCALEPAD_API_KEY is not set." >&2
  exit 2
fi

case "${SCALEPAD_API_REGION:-us}" in
  us) base="https://api.scalepad.com" ;;
  eu) base="https://eu.api.scalepad.com" ;;
  ca) base="https://ca.api.scalepad.com" ;;
  au) base="https://au.api.scalepad.com" ;;
  *) echo "SCALEPAD_API_REGION must be us, eu, ca or au." >&2; exit 2 ;;
esac

client_id="$1"
vendor_code="$2"
shift 2

url="$base/controlmap/v1/clients/$client_id/vendors/$vendor_code/documents"
failed=0

for f in "$@"; do
  if [ ! -s "$f" ]; then
    echo "SKIP  $f (missing or empty)"
    failed=1
    continue
  fi

  body="$(mktemp)"
  status="$(curl -sS -o "$body" -w '%{http_code}' -X POST "$url" \
    -H "x-api-key: $SCALEPAD_API_KEY" \
    -H "Accept: application/json" \
    -F "file=@$f")"

  case "$status" in
    201) echo "OK    $f" ;;
    413) echo "FAIL  $f (413: over the upload size limit; attach it in the ControlMap UI)"; failed=1 ;;
    *)   echo "FAIL  $f (HTTP $status): $(head -c 400 "$body")"; failed=1 ;;
  esac
  rm -f "$body"
done

exit "$failed"
