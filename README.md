# Icnspack-Builder

**[chris1111](https://github.com/chris1111)** created [Icnspack-Builder](https://github.com/chris1111/Icnspack-Builder) for OpenCore themes. The original repository is archived. Its author points to [OpenCanopy-Generator](https://github.com/chris1111/OpenCanopy-Generator) for newer work. This independent adaptation targets the older Icnspack-Builder only.

[Release 1.0](https://github.com/kaoskinkae/Icnspack-Builder/releases/tag/v1.0) · [Download ZIP](https://github.com/kaoskinkae/Icnspack-Builder/releases/download/v1.0/Icnspack-Builder-1.0.zip) · [Guía en castellano](GUIA.md) · [Original releases](https://github.com/chris1111/Icnspack-Builder/releases)

[Shared with chris1111 for review](https://github.com/kaoskinkae/Icnspack-Builder/issues/1) on 14 December 2026 · [Translation ZIP](https://github.com/user-attachments/files/36305596/Icnspack-Builder-es.zip). Independent community edition, pending feedback.

## What is included

- [Spanish resources](es.lproj) covering 74 menu entries and seven application messages. The original already included partial Spanish. This revision changes 45 values, including Paste, About and Open Recent.
- [AppleScript source](main.applescript) for the drop area, file search, progress, confirmation and destination prompts.
- [Build helper](icnspack-Build) with Spanish diagnostics. It works in a unique temporary directory and refuses to replace an existing Resource.zip. This is a separate workflow change for review.

## Build and verification

Run `bash preparar.sh` from the extracted directory on macOS with the original application in Applications. The script checks the original main.scpt fingerprint and creates a separate app beside the script. It only targets the tested package reporting version 1.0, build 1.1. The original Intel utilities must be present. The repository does not redistribute the app or its bundled executables.

Both strings tables passed plist validation and the AppleScript compiled. The helper produced two ICNS files from square and rectangular PNG samples, including an accented filename. Checksums confirmed both inputs and an existing ZIP were preserved. The Spanish welcome screen, menu headings and drop prompt were verified on macOS. End-to-end testing through the graphical file picker remains open.

## Credits

Original application and scripts © 2020 chris1111 · [MIT license](LICENSE). Original project credits include the OpenCore Team, pngquant, pkdesign, blackosx and Script Debugger. Third-party components retain their own licenses.

<sub>Spanish review requested by kaoskinkae · Prepared with OpenAI Codex</sub>
