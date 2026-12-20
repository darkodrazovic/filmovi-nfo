# filmovi-nfo

Za nove filmove u `~/Downloads` pravi `movie.nfo` za Jellyfin: engleski naziv filma, opis na srpskom (ćirilica, bez spojlera), veličinu fajla i tagove koje već koristiš u svojoj biblioteci.

## Instalacija

Potrebni su Linux, Python 3, `ffprobe` (`sudo apt install ffmpeg`) i prijavljen [Claude Code](https://claude.com/claude-code), koji piše opise i bira tagove.

```bash
git clone https://github.com/darkodrazovic/filmovi-nfo.git
cd filmovi-nfo
./install.sh
filmovi-nfo
```

Prvo pokretanje traži:

1. **Adresu servera**, na primer `http://192.168.1.10:8096`
2. **API ključ**: Jellyfin → Dashboard → API Keys → **+** → upiši naziv → kopiraj ključ
3. **Biblioteku filmova**, ako ih imaš više

Podešavanja se čuvaju u `~/.config/filmovi-nfo/config.json`, van ovog repozitorijuma. Promena: `filmovi-nfo --podesi`.

## Korišćenje

1. `filmovi-nfo` (pita samo kad nije siguran koji je film)
2. Prebaci film zajedno sa NFO fajlom u biblioteku i pokreni **Scan library**
3. `filmovi-nfo --uskladi` upisuje naziv, opis i tagove u Jellyfin i zaključava ih

| Opcija | Šta radi |
|---|---|
| `PUTANJA` | drugi folder ili jedan film |
| `--probno` | samo prikaži, ništa ne upisuj |
| `--da` | nikad ne pitaj, nesigurne filmove preskoči |
| `--pitaj` | traži potvrdu za svaki film |
| `--ponovo` | napravi nov NFO i tamo gde već postoji |

## Napomene

- Tagovi se biraju samo među onima koji već postoje u biblioteci, pa u njoj mora da bude bar jedan.
- `ispod-90-minuta`, `preko-3GB` i `klub-7.5-plus` (IMDb ocena) računa program.
- Za `--uskladi` putanja biblioteke mora da bude ista na ovom računaru i u Jellyfinu.
- Naziv, godina i opis filma, kao i spisak tagova sa nazivima filmova iz biblioteke, šalju se Claude-u.
