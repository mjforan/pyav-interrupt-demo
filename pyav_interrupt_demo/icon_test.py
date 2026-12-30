from pathlib import Path

from PySide6.QtGui import QIcon
from PySide6.QtWidgets import QApplication

app = QApplication([])

print("Theme name:", QIcon.themeName())
print("Fallback theme:", QIcon.fallbackThemeName())
print("Search paths:", QIcon.themeSearchPaths())

# List all discoverable icon names across all search paths
available_icons = set()
for base_path in QIcon.themeSearchPaths():
    p = Path(base_path)
    if p.exists():
        for ext in ("*.svg", "*.png"):
            for icon_file in p.rglob(ext):
                available_icons.add(icon_file.stem)

print(f"\nFound {len(available_icons)} icons.")
print(
    "Media/Call matches:",
    sorted(i for i in available_icons if "media" in i or "call" in i),
)
