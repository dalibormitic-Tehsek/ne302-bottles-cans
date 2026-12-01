# NE302 AI Model: Limenke i Plastične Flaše

Prilagođeni YOLOv8 model za CamThink NeoEyes NE302 (STM32N6 NPU) za detekciju limenki i plastičnih flaša.

## Specifikacija Modela
- **Arhitektura:** YOLOv8n (256x256 ulaz, UINT8)
- **Kvantizacija:** INT8 (ST Edge AI Core v4.0.1)
- **Izlaz:** `pp_od_yolo_v8_ui` (shape: 1x6x1344)
- **Kvantizacioni parametri izlaza:**
  - Scale: `0.00441297377`
  - Zero Point: `-128`
- **Klase (2):**
  - 0: `limenka`
  - 1: `plasticna_flasa`

## Deployment na kameru
1. Preuzmite `bottles_v4.0.0.0_pkg.bin` iz sekcije **Releases**.
2. Otvorite Web interfejs kamere -> **System Settings** -> **Import Firmware**.
3. U sekciji **AI Model** izaberite fajl i kliknite **Confirm Burn**.
