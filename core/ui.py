from PyQt6.QtWidgets import QApplication
from PyQt6.QtWidgets import QMainWindow, QWidget


class Window(QMainWindow):
    def __init__(self):
        super().__init__()
        self.app = QApplication.instance()
        self.setWindowTitle("My App")


class SubWindow(QWidget):
    def __init__(self, title:str='Untitled Window', window_size=(400, 400)):
        super().__init__()
        self.setWindowTitle(title)
        self.setFixedSize(*window_size)
        self.show()
