<p align="center">
  <img src="delfinLogoMarca.png" alt="DelfinApp Logo" width="200"/>
</p>

<h1 align="center">Pesetas Currency Mod</h1>
<h3 align="center">para Retro Rewind: Video Store Simulator</h3>

<p align="center">
  <img src="https://img.shields.io/badge/version-1.0.0-d49a26?style=for-the-badge" alt="Version"/>
  <img src="https://img.shields.io/badge/autor-ShiryuL-ffd700?style=for-the-badge" alt="Autor"/>
  <img src="https://img.shields.io/badge/marca-DelfinApp-d49a26?style=for-the-badge" alt="Marca"/>
  <img src="https://img.shields.io/badge/fuente-Cyberfall-ffd700?style=for-the-badge" alt="Fuente"/>
</p>

<p align="center">
  Reemplaza el dolar (<strong>$</strong>) por <strong>Pesetas (Pts)</strong> en la interfaz del juego,<br/>
  usando la tasa de cambio historica de 1993: <strong>1 USD = 166,386 Pts</strong>
</p>

---

## Caracteristicas

- Convierte todos los precios del juego de dolares a pesetas espanolas
- Formato autentico espanol: `1.250 Pts` (punto como separador de miles)
- Tasa de cambio real de febrero de 1993, fiel a la epoca del juego
- Actualizacion en tiempo real de todos los textos de la UI
- Totalmente configurable (tasa, simbolo, formato)

## Requisitos

- [Retro Rewind: Video Store Simulator](https://store.steampowered.com/app/3552140/) (Steam)
- [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS/releases) (Unreal Engine Scripting System)

## Instalacion

### 1. Instalar UE4SS

1. Descarga la ultima version de [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS/releases)
2. Localiza la carpeta del juego en Steam:
   - Steam > Biblioteca > Click derecho en "Retro Rewind" > Propiedades > Archivos Instalados > Examinar
3. Extrae UE4SS en la carpeta del ejecutable del juego:
   ```
   RetroRewind\Binaries\Win64\
   ```
4. Abre `UE4SS-settings.ini` y verifica:
   ```ini
   bEnableModLoading = true
   bEnableLuaMods = true
   ```

### 2. Instalar el mod

Copia la carpeta `Mods/PesetasCurrency/` de este repositorio dentro de la carpeta `Mods\` de UE4SS:

```
RetroRewind\Binaries\Win64\Mods\PesetasCurrency\
  enabled.txt
  Scripts\
    main.lua
```

### 3. Ejecutar

Inicia el juego normalmente. En la consola de UE4SS (F10) veras:

```
============================================
  PESETAS CURRENCY MOD v1.0.0
  por ShiryuL | DelfinApp
============================================
[PesetasCurrency] Mod cargado correctamente!
[PesetasCurrency] Los precios se mostraran en Pesetas
```

## Configuracion

Edita `Scripts/main.lua` para personalizar:

| Variable | Valor por defecto | Descripcion |
|----------|-------------------|-------------|
| `exchange_rate` | `166.386` | Tasa de cambio USD a Pesetas |
| `symbol` | `"Pts"` | Simbolo mostrado |
| `symbol_after` | `true` | `true` = "1.250 Pts", `false` = "Pts 1.250" |
| `thousands_sep` | `"."` | Separador de miles |

## Metodo alternativo de modding

Para otros tipos de mods en Retro Rewind (no este mod):

| Tipo | Ruta | Ejemplo |
|------|------|---------|
| Videos VHS | `Content\Movies\VHS\Public\` | Renombrar a `RR_Channel_Public.mp4` |
| Videos Policia | `Content\Movies\VHS\Police\` | Renombrar a `RR_Channel_Police.mp4` |
| Videos Sci-Fi | `Content\Movies\VHS\Scifi\` | Renombrar a `RR_Channel_Scifi.mp4` |
| Mods .pak | `Content\Paks\~mods\` | Colocar archivo `.pak` dentro |

## Estructura del proyecto

```
PesetasMod/
  README.md
  LEEME_INSTALACION.txt
  delfinLogoMarca.png         # Logo DelfinApp
  Cyberfall.otf               # Fuente de marca
  Mods/
    PesetasCurrency/
      enabled.txt             # Activa el mod en UE4SS
      Scripts/
        main.lua              # Logica del mod
```

## Notas

- Este mod es **solo visual** — cambia como se muestran los precios, no la economia del juego
- El juego es **single-player**, no hay riesgo de ban
- Compatible con otros mods (Real Movies Mod, custom videos, etc.)

---

<p align="center">
  Hecho con cariño por <strong>ShiryuL</strong> | <strong>DelfinApp</strong><br/>
  <sub>Fuente: Cyberfall | Color: <img src="https://img.shields.io/badge/-%23d49a26-d49a26" alt="#d49a26"/> Dorado</sub>
</p>
