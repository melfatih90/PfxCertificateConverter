#!/bin/bash

#write a bash script that extracts the private key, certificate, CA bundle, and full chain from a given .pfx file using openssl.
if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <certificate.pfx> <pfx_password>"
  exit 1
fi

PFX_FILE="$1"
PFX_PASS="$2"


read -p "Enter export base name (example: elfatih): " EXPORT_NAME

if [ -z "$EXPORT_NAME" ]; then
  echo "Export name cannot be empty"
  exit 1
fi

OUT_DIR="./nginx_certs_$EXPORT_NAME"
mkdir -p "$OUT_DIR"

echo " Extracting private key..."
openssl pkcs12 \
  -in "$PFX_FILE" \
  -nocerts \
  -nodes \
  -passin pass:"$PFX_PASS" \
  -out "$OUT_DIR/$EXPORT_NAME.key"

echo "Extracting certificate..."
openssl pkcs12 \
  -in "$PFX_FILE" \
  -clcerts \
  -nokeys \
  -passin pass:"$PFX_PASS" \
  -out "$OUT_DIR/$EXPORT_NAME.crt"

echo " Extracting CA bundle..."
openssl pkcs12 \
  -in "$PFX_FILE" \
  -cacerts \
  -nokeys \
  -passin pass:"$PFX_PASS" \
  -out "$OUT_DIR/$EXPORT_NAME-ca-bundle.crt"

echo "Creating full chain..."
cat "$OUT_DIR/$EXPORT_NAME.crt" "$OUT_DIR/$EXPORT_NAME-ca-bundle.crt" \
  > "$OUT_DIR/$EXPORT_NAME.fullchain.crt"

echo " Done!"
echo "Export folder: $OUT_DIR"
echo "Thanks for using this script. dont forget to star the repo!"
ls -1 "$OUT_DIR"
