## Usage

MeTube on the Docker VM, with a tagger that fills in title, artist and album and moves songs into the music library.

## Structure

```
metube-mod
├── .github
│   └── workflows
├── AGENTS.md
├── app
│   ├── server.py
│   ├── index.html
│   ├── metadata.py
│   └── lookup.py
├── static
├── Dockerfile
├── VERSION
├── metube-compose.yml
└── metube.env
```

- **workflows** - a change on `main` publishes the image.
- **app** - the tagger, which shows MeTube inside its own page.
  - **lookup.py** - finds the title, artist and album of a new download.
- **VERSION** - the release number, shown under the tagger's title with MeTube's own.
- **metube-compose.yml** - the stack, at `http://<host-ip>:3203`.
- **metube.env** - the settings: load it in Portainer and fill in keys there, never in this public repo.

## Settings

- **PIN** - asked before Move to library or Delete; blank lets anyone: `ADMIN_PIN`.
- **Fingerprint** - a free key from acoustid.org to match a song by its sound; blank skips it: `ACOUSTID_KEY`.
- **Local model** - a llama.cpp server that splits messy file names; blank skips it: `LLM_URL`.
- **Stores** - the iTunes stores searched, in order: `LOOKUP_COUNTRIES` (`us,sg`).
- **Auto-fill** - nothing is written to a song until Apply. The Auto-fill button looks it up again; `AUTO_LOOKUP=false` turns it off.

## Folders

```
/mnt/sec/media/music
└── downloads
/mnt/sec/apps/metube/config
```

- **music** - the library songs are moved into.
- **downloads** - new songs wait here. Deleting one in MeTube deletes the file.

## Resources

- [alexta69/metube](https://github.com/alexta69/metube)
