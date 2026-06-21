pacman -S mingw-w64-x86_64-gcc mingw-w64-i686-gcc make python-pip
pip install scons --break-system-packages
python misc/scripts/install_winrt.py
python misc/scripts/install_d3d12_sdk_windows.py
python misc/scripts/install_accesskit.py
python misc/scripts/install_angle.py
scons platform=windows target=editor arch=x86_64 use_mingw=yes production=yes lto=full linker=lld