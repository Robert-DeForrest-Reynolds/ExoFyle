from core.ui import *
from PyQt6.QtCore import QPoint, QSize
from PyQt6.QtGui import QScreen
from PyQt6.QtWidgets import QApplication


class ExoFyle(QApplication):
    def __init__(self, argv: list[str]) -> None:
        super().__init__(argv)
        self.current_screen:QScreen|None = self.primaryScreen()

        self.minimized_margin =\
            self.minimized_margin_x,\
            self.minimized_margin_y\
            = (120, 90)

        self.main_window = ExoWindow(title="ExoFyle")
        print(self.main_window.maximumHeight())


        if not self.current_screen:
            print("No primary screen could be found. Cannot find monitor for some reason.")
        else:
            self.main_window.move(QPoint(self.minimized_margin_x//2,
                                         self.minimized_margin_y//2))
            self.main_window.resize(self.current_screen.size() - QSize(*self.minimized_margin))

        self.main_window.show()

        self.sub_window = ExoWindow()
        self.sub_window.show()
