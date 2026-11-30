# awesome-seeed-studio-epaper

EspHub projects and firmware examples for the **Seeed Studio XIAO ePaper and TRMNL** series (`seeed-studio/xiao-epaper-display-board-ee02`, `seeed-studio/xiao-epaper-display-board-ee03`, `seeed-studio/xiao-epaper-display-board-ee04`, `seeed-studio/xiao-epaper-display-board-ee05`, `seeed-studio/trmnl-7-5-og-diy-kit`).

## Supported Boards

| Board ID | Model | SoC | Flash | PSRAM |
|---|---|---|---|---|
| `seeed-studio/xiao-epaper-display-board-ee02` | Seeed Studio XIAO ePaper Display Board EE02 | `esp32s3` | 16 MB (Quad) | Octal |
| `seeed-studio/xiao-epaper-display-board-ee03` | Seeed Studio XIAO ePaper Display Board EE03 | `esp32s3` | 16 MB (Quad) | Octal |
| `seeed-studio/xiao-epaper-display-board-ee04` | Seeed Studio XIAO ePaper Display Board EE04 | `esp32s3` | 16 MB (Quad) | Octal |
| `seeed-studio/xiao-epaper-display-board-ee05` | Seeed Studio XIAO ePaper Display Board EE05 | `esp32s3` | 16 MB (Quad) | Octal |
| `seeed-studio/trmnl-7-5-og-diy-kit` | Seeed Studio TRMNL 7.5″ (OG) DIY Kit | `esp32s3` | 16 MB (Quad) | Octal |

## Projects

| Slug | Name | Boards | EspHub Project ID |
|---|---|---|---|
| `blink` | XIAO ePaper & TRMNL Blink | `seeed-studio/xiao-epaper-display-board-ee02`, `seeed-studio/xiao-epaper-display-board-ee03`, `seeed-studio/xiao-epaper-display-board-ee04`, `seeed-studio/xiao-epaper-display-board-ee05`, `seeed-studio/trmnl-7-5-og-diy-kit` | `4dfa65bb-50ed-4159-b3e1-02d8b0cf04f5` |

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
