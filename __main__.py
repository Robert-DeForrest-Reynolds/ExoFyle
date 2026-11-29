from sys import exit, argv

if __name__ != '__main__':
    print("Cannot import ExoFyle/__main__.py")
    exit(1)

from . import ExoFyle, Window

print("Launching ExoFyle...")

app = ExoFyle(argv)
window = Window(app)
window.show()
exit(app.exec())
