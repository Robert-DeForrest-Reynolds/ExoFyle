from PyQt6.QtWidgets import QApplication


from PyQt6.QtGui import QColor, QPalette
from PyQt6.QtCore import QSize
from PyQt6.QtWidgets import QApplication, QPushButton, QMainWindow, QWidget, QVBoxLayout, QLabel

class ExoFyle(QApplication):
    def __init__(self, argv: list[str]) -> None:
        super().__init__(argv)


class Window(QMainWindow):
    def __init__(self, app:QApplication):
        super().__init__()
        self.app = QApplication.instance()
        self.setWindowTitle("My App")


class SubWindow(QWidget):
    def __init__(self, title:str='Untitled Window', window_size=(400, 400)):
        super().__init__()
        self.setWindowTitle(title)
        self.setFixedSize(*window_size)
        self.show()
