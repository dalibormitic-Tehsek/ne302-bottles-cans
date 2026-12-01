#!/bin/bash
set -e

# Skripta za sklapanje modela i pravljenje OTA paketa za NE302
# Korak 1: Spajanje NPU koda i konfiguracije
python3 Script/model_packager.py create \
  --model Model/build/network_rel.bin \
  --config Model/weights/bottles.json \
  --output Model/build/ne302_Model.bin

# Korak 2: Pravljenje verifikovanog OTA paketa za kameru
python3 Script/ota_packer.py Model/build/ne302_Model.bin \
  -o Model/build/models/bottles_v4.0.0.0_pkg.bin \
  -n "bottles" \
  -d "Bottles and cans detection model for NE302" \
  -t ai_model \
  -v "4.0.0.0" \
  -m "0x3020"

echo "Paket je spreman: Model/build/models/bottles_v4.0.0.0_pkg.bin"
