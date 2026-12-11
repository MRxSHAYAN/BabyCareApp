---
inclusion: always
---

# BabyCare UI Style Rules

- Keep widgets simple, readable, and modular (`StatelessWidget` / `StatefulWidget`), written like straightforward human Flutter code.

- Avoid over-engineering, custom animation frameworks, or complex state patterns for basic UI sections.

- Use `CustomScrollView` + `SliverAppBar` for scrollable pages, and `Row` + `Expanded` + `AspectRatio` for 2-column product grids instead of fixed heights that cause `RenderFlex` overflow.

- Always wrap network images in `ClipRRect` with an `errorBuilder` fallback.

- Use the BabyCare palette: `#F4F6FA` background, `#FFFFFF` cards, `#568BC6` primary blue, `#B8D4F5` soft blue, `#1A1D1F` primary text, and `#8A929E` secondary text. The reference image is inside `assets/img/`.
