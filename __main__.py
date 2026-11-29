# This script simply creates an instance of ExoFyle, and launches it.
# See core/exofyle.py as main file

from sys import exit, argv

if __name__ != '__main__':
    print("Cannot import ExoFyle/__main__.py")
    exit(1)

from . import ExoFyle

app = ExoFyle(argv)
exit(app.exec())
