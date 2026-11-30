# cv.md is a copy of the canonical CV in the Obsidian vault.
.PHONY: all clean
all: cv.pdf

cv.pdf: cv.md cv.css break.lua build.sh
	./build.sh

clean:
	rm -f cv.html cv.pdf
