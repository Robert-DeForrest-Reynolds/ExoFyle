Build:
	gcc Source/Main.c -o BuildsExoFyle -v -IThirdParty/Raylib/include -LThirdParty/Raylib/lib -lraylib -lopengl32 -lgdi32 -lwinmm && ./ExoFyle.exe