.PHONY: setup build watch clean

TYPST_VERSION := 0.15.1
TYPST := .tools/typst-$(TYPST_VERSION)/typst

setup: $(TYPST)

$(TYPST):
	@mkdir -p "$(dir $@)"
	@set -eu; \
	case "$$(uname -s)-$$(uname -m)" in \
		Linux-x86_64) target=x86_64-unknown-linux-musl ;; \
		Linux-aarch64|Linux-arm64) target=aarch64-unknown-linux-musl ;; \
		Darwin-x86_64) target=x86_64-apple-darwin ;; \
		Darwin-arm64|Darwin-aarch64) target=aarch64-apple-darwin ;; \
		*) echo "Unsupported platform: $$(uname -s)-$$(uname -m)" >&2; exit 1 ;; \
	esac; \
	archive="typst-$$target.tar.xz"; \
	url="https://github.com/typst/typst/releases/download/v$(TYPST_VERSION)/$$archive"; \
	curl -fsSL "$$url" -o "$(dir $@)$$archive"; \
	tar -xJf "$(dir $@)$$archive" -C "$(dir $@)"; \
	mv "$(dir $@)typst-$$target/typst" "$@"; \
	rm -rf "$(dir $@)typst-$$target" "$(dir $@)$$archive"

build: setup
	$(TYPST) compile main.typ percorso-senior.pdf

watch: setup
	$(TYPST) watch main.typ percorso-senior.pdf

clean:
	rm -f percorso-senior.pdf
