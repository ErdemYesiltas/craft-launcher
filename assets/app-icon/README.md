# StudioCraft app icon

The app icon is the **StudioCraft mark** in [`assets/brand/studiocraft-mark.svg`](../brand/studiocraft-mark.svg).
Every file in this directory is rendered from it by `packaging/icons.sh`.

## Files

- `studiocraft.svg`: a copy of `assets/brand/studiocraft-mark.svg`; also the hicolor scalable icon.
- `studiocraft-1024.png`: 1024 px render, with extra transparent margin for Apple's icon grid.
- `studiocraft.icns`: macOS bundle icon (`CFBundleIconFile`).
- `studiocraft.ico`: Windows icon, 16–256 px, embedded in the `.exe` by `apps/studiocraft/build.rs`
  and used by the MSI.
- `hicolor/<size>/apps/io.github.erdemyesiltas.studiocraft.png` (16–512) and
  `hicolor/scalable/apps/io.github.erdemyesiltas.studiocraft.svg`: Linux icon theme.
- The tray / menu-bar icon is the same mark, rendered into `assets/brand/studiocraft-mark-black-44.png`
  (macOS template, 22 pt @2x) and `assets/brand/studiocraft-mark-64.png` (colour; Windows, Linux, FreeBSD).

## Regenerate

Run `packaging/icons.sh` on any OS. It needs `resvg`; the `.ico` and `.icns` are packed by
`cargo xtask ico` and `cargo xtask icns`. Change the SVGs in `assets/brand/`, never these files.
