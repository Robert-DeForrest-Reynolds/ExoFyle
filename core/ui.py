from PyQt6.QtGui import QKeyEvent
from PyQt6.QtCore import Qt
from PyQt6.QtWidgets import QWidget, QApplication


class ExoWindow(QWidget):
    def __init__(self, title:str='Untitled Window', window_size=(400, 400)) -> None:
        super().__init__()
        self.app = QApplication.instance()
        self.setWindowTitle(title)
        # self.setFixedSize(*window_size)

    def keyPressEvent(self, press_event: QKeyEvent | None, /) -> None:
        if press_event is not None and\
        press_event.key() == Qt.Key.Key_Escape:
                self.close()

        super().keyPressEvent(press_event)
