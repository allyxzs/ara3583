CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3583-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3583 demo
grafico:
	./bin/ara3583 grafico assets/grafico.svg
serve:
	./bin/ara3583 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3583 demo
	./bin/ara3583 grafico /tmp/ara3583-grafico.svg
	diff assets/grafico.svg /tmp/ara3583-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3583-bin
clean:
	rm -f bin/ara3583-bin
