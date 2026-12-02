# Percorso Senior

Taccuino A5 in Typst per il Percorso Senior della Sezione CNGEI di Torino.

Il contenuto e il codice sorgente sono forniti come materiale non ufficiale.

L'illustrazione di copertina è di GDJ, [Cowboys silhouette, sunset hike](https://pixabay.com/vectors/cowboys-silhouette-sunset-hike-8005806/), usata secondo la Pixabay Content License.

## Setup locale

```sh
make setup
```

Il comando scarica Typst 0.15.1 in `.tools/` (Linux o macOS, x86_64 o ARM64).
`make build` e `make watch` eseguono automaticamente il binario locale.

## Compilazione

```sh
make build
```

Il PDF viene generato come `percorso-senior.pdf`.

## Versioni pubblicate

- [Scarica l'ultimo PDF](https://github.com/naufraghi/libretto-percorso-senior/releases/latest/download/percorso-senior.pdf)
- [Archivio delle release](https://github.com/naufraghi/libretto-percorso-senior/releases)

Le release versionate vengono create automaticamente per ogni tag `v*` e includono il PDF compilato.

Per ricompilare automaticamente durante le modifiche:

```sh
make watch
```

Per rimuovere il PDF generato:

```sh
make clean
```
