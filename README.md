# awesome-seeed-studio-epaper

EspHub projects and firmware examples for the **Seeed Studio XIAO ePaper and TRMNL** series (`seeed-studio/xiao-epaper-display-board-ee02`, `seeed-studio/xiao-epaper-display-board-ee03`, `seeed-studio/xiao-epaper-display-board-ee04`, `seeed-studio/xiao-epaper-display-board-ee05`, `seeed-studio/trmnl-7-5-og-diy-kit`).

## On EspHub

[EspHub](https://esphub.ai) gives coding agents such as Claude Code, Codex, and Cursor MCP tools to build, wirelessly OTA-flash, roll back, and remotely access ESP32 boards. The projects in this repository are published to the EspHub catalog and can be installed over the air.

- **Board pages:** [Seeed Studio XIAO ePaper Display Board EE02](https://esphub.ai/boards/seeed-studio/xiao-epaper-display-board-ee02) · [Seeed Studio XIAO ePaper Display Board EE03](https://esphub.ai/boards/seeed-studio/xiao-epaper-display-board-ee03) · [Seeed Studio XIAO ePaper Display Board EE04](https://esphub.ai/boards/seeed-studio/xiao-epaper-display-board-ee04) · [Seeed Studio XIAO ePaper Display Board EE05](https://esphub.ai/boards/seeed-studio/xiao-epaper-display-board-ee05) · [Seeed Studio TRMNL 7.5″ (OG) DIY Kit](https://esphub.ai/boards/seeed-studio/trmnl-7-5-og-diy-kit)
- **Project pages:** [TRMNL E-Ink Dashboard](https://esphub.ai/projects/trmnl-e-ink-dashboard)
- **Compare:** [ESP32-S3 boards with display](https://esphub.ai/boards/best/esp32-s3-display) · [ESP32 e-paper boards](https://esphub.ai/boards/best/esp32-epaper) · [Battery-powered ESP32 boards](https://esphub.ai/boards/best/esp32-battery)
- **Browse:** [All Seeed Studio boards](https://esphub.ai/boards/seeed-studio) · [All ESP32 boards](https://esphub.ai/boards) · [All projects](https://esphub.ai/projects)

## Supported Boards

| Board ID | Model | SoC | Flash | PSRAM |
|---|---|---|---|---|
| `seeed-studio/xiao-epaper-display-board-ee02` | Seeed Studio XIAO ePaper Display Board EE02 | `esp32s3` | 16 MB (Quad) | Octal |
| `seeed-studio/xiao-epaper-display-board-ee03` | Seeed Studio XIAO ePaper Display Board EE03 | `esp32s3` | 16 MB (Quad) | Octal |
| `seeed-studio/xiao-epaper-display-board-ee04` | Seeed Studio XIAO ePaper Display Board EE04 | `esp32s3` | 16 MB (Quad) | Octal |
| `seeed-studio/xiao-epaper-display-board-ee05` | Seeed Studio XIAO ePaper Display Board EE05 | `esp32s3` | 16 MB (Quad) | Octal |
| `seeed-studio/trmnl-7-5-og-diy-kit` | Seeed Studio TRMNL 7.5″ (OG) DIY Kit | `esp32s3` | 16 MB (Quad) | Octal |

## Projects (1)

| Slug | Name | Boards | EspHub Project ID |
|---|---|---|---|
| `trmnl` | TRMNL for 7.5" OG DIY Kit | `seeed-studio/trmnl-7-5-og-diy-kit` | `d34ceb54-1c6d-4e9b-becb-fb2d37a7a627` |

## Local Validation & Build

```bash
npm run validate
npm test
python3 scripts/build.py --all --out dist
```

## Return to EspHub Bootloader

Hold the listed button while powering on the board. Keep it pressed until the application samples it at startup.

| Board | Button |
|---|---|
| `seeed-studio/trmnl-7-5-og-diy-kit` | Button D1 / KEY0 |
| `seeed-studio/xiao-epaper-display-board-ee02` | KEY0 |
| `seeed-studio/xiao-epaper-display-board-ee03` | KEY0 |
| `seeed-studio/xiao-epaper-display-board-ee04` | KEY0 |
| `seeed-studio/xiao-epaper-display-board-ee05` | Key1 / KEY0 |

For an in-app **Return to EspHub Bootloader** action, include `eh_agent.h` and call `eh_enter_bootloader()` after `eh_agent_start()` succeeds. The device restarts on success. If the call returns an error, report it in the application.
