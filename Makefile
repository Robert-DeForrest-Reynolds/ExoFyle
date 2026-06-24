Build:
	gcc Source/Main.c -o ExoFyle -v -IThirdParty/Raylib/include -LThirdParty/Raylib/lib -lraylib -lopengl32 -lgdi32 -lwinmm && ./ExoFyle.exe