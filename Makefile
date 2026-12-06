.PHONY: build dev clean

build:
	inkssg build .

dev:
	inkssg serve .

clean:
	rm -rf public
