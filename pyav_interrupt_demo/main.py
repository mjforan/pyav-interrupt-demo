import sys

import av
import PySide6.QtCore
from PySide6.QtWidgets import QApplication

from .main_widget import MainWidget


def main():
    print(PySide6.__version__)
    print(PySide6.QtCore.__version__)
    print(av.__version__)

    app = QApplication([])

    widget = MainWidget()
    widget.resize(800, 600)
    widget.show()

    sys.exit(app.exec())
