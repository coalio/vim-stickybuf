Glad to see you want to contribute to the project!

Here's all you need to know, it's not much since the plugin is pretty basic.

## Publishing

1. **Helptags** – From the repo root, run:
   ```bash
   ./scripts/helptags.sh
   ```
   or inside Vim with the plugin on `runtimepath`:
   ```vim
   :helptags doc
   ```
   Commit the generated `doc/tags` if you want installs to have help without running helptags.

2. **Version tag** – Tag a release so users can pin versions:
   ```bash
   git tag -s v1.0.0 -m 'v1.0.0'
   git push origin v1.0.0
   ```
   Users can then install with `Plug 'coal/vim-stickybuf', { 'tag': 'v1.0.0' }` or similar in case they want to pin a
   specific version.

