.PHONY: help clean dev pub

help:
	@echo 'Run `make clean` to remove `dist/`.'
	@echo 'Run `make dev` to serve the site locally with live reload.'
	@echo 'Run `make pub` to build the site into `dist/` with Typst bundle export.'

BLOG_DIR := src/pages/blog
MANIFEST_DIR := src/.index
POST_MANIFEST := $(MANIFEST_DIR)/posts.txt
POST_DIRS := $(wildcard $(BLOG_DIR)/*/)
POSTS := $(wildcard $(BLOG_DIR)/*/index.typ)
SLUGS := $(patsubst $(BLOG_DIR)/%/index.typ,%,$(POSTS))

$(POST_MANIFEST): $(BLOG_DIR) $(POST_DIRS)
	@mkdir -p $(MANIFEST_DIR)
	@printf '%s\n' $(SLUGS) > $@.tmp
	@mv $@.tmp $@

clean:
	rm -rf dist $(MANIFEST_DIR)

dev: $(POST_MANIFEST)
	typst watch --features html,bundle --format bundle --root "$(CURDIR)" src/main.typ dist

pub: $(POST_MANIFEST)
	typst compile --features html,bundle --format bundle --root "$(CURDIR)" src/main.typ dist
