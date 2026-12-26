CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4525-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4525 demo
grafico:
	./bin/ara4525 grafico assets/grafico.svg
serve:
	./bin/ara4525 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4525 demo
	./bin/ara4525 grafico /tmp/ara4525-grafico.svg
	diff assets/grafico.svg /tmp/ara4525-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4525-bin
clean:
	rm -f bin/ara4525-bin
