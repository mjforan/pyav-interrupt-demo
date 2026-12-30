from PySide6.QtCore import Slot
from PySide6.QtWidgets import QPushButton, QStyle, QVBoxLayout, QWidget


class MainWidget(QWidget):
    def __init__(self):
        super().__init__()

        self.button = QPushButton()
        self.play_icon = self.button.style().standardIcon(
            QStyle.StandardPixmap.SP_MediaPlay
        )
        self.pause_icon = self.button.style().standardIcon(
            QStyle.StandardPixmap.SP_MediaPause
        )
        self.button.setIcon(self.play_icon)
        self.layout = QVBoxLayout(self)
        self.layout.addWidget(self.button)

        self.button.clicked.connect(self.toggle)

    @Slot()
    def toggle(self):
        if self.button.icon().cacheKey() == self.play_icon.cacheKey():
            self.button.setIcon(self.pause_icon)
        else:
            self.button.setIcon(self.play_icon)
