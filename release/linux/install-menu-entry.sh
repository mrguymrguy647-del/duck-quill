#!/bin/sh
# Adds Duck Quill to your applications menu (for your account only) and
# makes .quill pictures open in it. Run it again if you move this folder.
here=$(cd "$(dirname "$0")" && pwd)
apps="$HOME/.local/share/applications"
mkdir -p "$apps" "$HOME/.local/share/mime/packages"
cat > "$apps/duck-quill.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Duck Quill
Comment=Paint, draw and animate
Exec="$here/DuckQuill" %f
Icon=$here/brand/duck-quill-icon-256.png
Terminal=false
Categories=Graphics;2DGraphics;RasterGraphics;
MimeType=application/x-duck-quill;
DESKTOP
cat > "$HOME/.local/share/mime/packages/duck-quill.xml" <<MIME
<?xml version="1.0" encoding="UTF-8"?>
<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
  <mime-type type="application/x-duck-quill">
    <comment>Duck Quill picture</comment>
    <glob pattern="*.quill"/>
    <glob pattern="*.artapp"/>
  </mime-type>
</mime-info>
MIME
update-mime-database "$HOME/.local/share/mime" 2>/dev/null
update-desktop-database "$apps" 2>/dev/null
xdg-mime default duck-quill.desktop application/x-duck-quill 2>/dev/null
echo "Duck Quill is in your applications menu, and .quill pictures open in it."
