# cv/cv.md is a copy of the canonical CV in the Obsidian vault.
.PHONY: all clean
all: cv.pdf

cv.pdf: cv/cv.md cv/cv.css cv/build.sh
	cv/build.sh

clean:
	rm -rf cv/build cv.pdf
