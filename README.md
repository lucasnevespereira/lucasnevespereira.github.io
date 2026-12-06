# lucasnevespereira.github.io

Personal site at [lucasnp.dev](https://lucasnp.dev), built with [inkssg](https://github.com/snowztech/inkssg).

## Preview

You only need Go. The inkssg version is pinned in `go.mod`, for your machine and for the deploy.

```
make dev
```

Serves the site at http://localhost:3000 and reloads the page as you edit. The snowz page is at http://localhost:3000/snowz.html.

`make build` runs `main.go`, which renders `pages/index/content.md` with the `minimal` theme into `public/`. Site data lives in `ink.yaml`.

## Updating inkssg

```
go get github.com/snowztech/inkssg@latest && go mod tidy
```

## Files

- `static/` is the place for images and anything else that needs a short URL. inkssg copies it to the root of `public/` as is, so `static/picture.jpg` is served at `lucasnp.dev/picture.jpg`.
- `assets/` holds the favicons the theme expects under `/assets/icons/`.

The snowz page lives in `static/` as `snowz.html`, served at `lucasnp.dev/snowz`. It is not rendered by inkssg, it only reuses the theme's stylesheet.

## Deploy

Push to `main`. The `Deploy` workflow builds the site and publishes `public/` to GitHub Pages.
