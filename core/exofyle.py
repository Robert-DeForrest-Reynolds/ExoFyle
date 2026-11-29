from core.ui import *

from PyQt6.QtWidgets import QApplication


class ExoFyle(QApplication):
    def __init__(self, argv: list[str]) -> None:
        super().__init__(argv)

        self.window = Window()
        self.window.show()
