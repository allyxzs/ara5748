CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5748-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5748 demo
grafico:
	./bin/ara5748 grafico assets/grafico.svg
serve:
	./bin/ara5748 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5748 demo
	./bin/ara5748 grafico /tmp/ara5748-grafico.svg
	diff assets/grafico.svg /tmp/ara5748-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5748-bin
clean:
	rm -f bin/ara5748-bin
