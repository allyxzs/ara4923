CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4923-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4923 demo
grafico:
	./bin/ara4923 grafico assets/grafico.svg
serve:
	./bin/ara4923 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4923 demo
	./bin/ara4923 grafico /tmp/ara4923-grafico.svg
	diff assets/grafico.svg /tmp/ara4923-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4923-bin
clean:
	rm -f bin/ara4923-bin
