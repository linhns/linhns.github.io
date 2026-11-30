.PHONY: format tags

format:
	uvx --with mdformat-gfm --with mdformat-frontmatter --with mdformat-footnote --with mdformat-gfm-alerts mdformat .

tags:
	ruby scripts/sync-tags.rb
