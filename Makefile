LZ_REPO_URL := https://github.com/TeXhackse/LaTeX-ZUGFeRD
LZ_REPO_DIR := latex-zugferd

ifndef FILE
$(error FILE is not set. Usage: make pdf FILE=yourfile.tex)
endif

update-deps:
	@if [ -d "$(LZ_REPO_DIR)/.git" ]; then \
		echo "Updating $(LZ_REPO_DIR)…"; \
		git -C $(LZ_REPO_DIR) pull --ff-only; \
	else \
		echo "Cloning $(LZ_REPO_URL)…"; \
		git clone $(LZ_REPO_URL) $(LZ_REPO_DIR); \
	fi
build: update-deps
	podman build . -t nohn/zugferd
pdf: build
	podman run --rm -ti -v .:/workdir -w /workdir nohn/zugferd latexmk -lualatex $(FILE)
