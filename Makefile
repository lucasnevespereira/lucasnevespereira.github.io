.PHONY: build dev clean

build:
	go run .

# The inkssg CLI at the version in go.mod, so nothing to install.
dev:
	go run github.com/snowztech/inkssg/cmd/inkssg serve .

clean:
	rm -rf public
