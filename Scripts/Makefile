VERSION:=0.0.0.35
ExoFyle: Main.c
	../Builds/ExoFyle.exe
Main.c:
	gcc ../Source/Main.c -o ../Builds/ExoFyle -v -I../ThirdParty/Raylib/include -L../ThirdParty/Raylib/lib -lraylib -lopengl32 -lgdi32 -lwinmm -D_VERSION=\"$(VERSION)\"
