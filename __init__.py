# This file simply acts as a collection script for the various modules of ExoFyle
# As the modules are built to be uncoupled, they are by default accessible simply
# from use ExoFyle as a library/API.

from .core.exofyle import ExoFyle

__all__ = ["ExoFyle"]
