# TieShan Kun Codex Pet

Language: [中文](README.md) | English

This is an unofficial community desktop pet for the OpenAI Codex desktop app. The pet is named `TieShan Kun` and is packaged in the Codex custom pet directory format.

```text
pets/tieshan-kun/
  pet.json
  spritesheet.webp
```

![TieShan Kun contact sheet](docs/contact-sheet.png)

## Pet Info

| Field | Value |
| --- | --- |
| Pet ID | `tieshan-kun` |
| Display name | `TieShan Kun` |
| Spritesheet | `1536 x 1872` WebP with alpha |
| Cell size | `192 x 208` |
| Grid | `8 x 9` |
| Validation | `docs/validate.json` |

## Install On Windows

Clone this repository, then run this command from the repository root:

```powershell
.\install.ps1
```

Or install manually:

```powershell
$petDir = Join-Path $env:USERPROFILE ".codex\pets\tieshan-kun"
New-Item -ItemType Directory -Force -Path $petDir | Out-Null
Copy-Item .\pets\tieshan-kun\pet.json $petDir -Force
Copy-Item .\pets\tieshan-kun\spritesheet.webp $petDir -Force
```

Restart Codex, then choose the pet from `/pet` or from the Codex appearance settings.

## Install On macOS Or Linux

```bash
mkdir -p ~/.codex/pets/tieshan-kun
cp pets/tieshan-kun/pet.json ~/.codex/pets/tieshan-kun/
cp pets/tieshan-kun/spritesheet.webp ~/.codex/pets/tieshan-kun/
```

Restart Codex, then choose the pet from `/pet` or from the Codex appearance settings.

## Files

- `pets/tieshan-kun/pet.json`: Codex pet metadata.
- `pets/tieshan-kun/spritesheet.webp`: Final transparent animation spritesheet.
- `docs/contact-sheet.png`: Visual QA sheet for all animation rows.
- `docs/validate.json`: Validation output for the spritesheet.
- `install.ps1`: Windows installer script.

## Notes

This is an unofficial community work. It is not affiliated with OpenAI, Codex, Idol Producer, or any referenced public figure. Trademarks and names belong to their respective owners.

## Acknowledgements

Thanks to the [LinuxDo community](https://linux.do/) for the discussions and feedback around Codex pet sharing.

## License

Released under the MIT License. See `LICENSE`.
