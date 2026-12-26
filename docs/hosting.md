# Hosting the game

`dist/web/` is the whole website: about 150 plain files, 149 MB. The game runs in the player's browser, so the server only hands out files. No database, no Node.js, no special headers.

## On your own server

1. Build it (`npm ci`, `npm run build`) or unpack the `-web.zip` of a release.
2. Put the content of `dist/web/` in any folder of an HTTPS site. The address must end in `/`. All addresses inside are relative, so any folder name works.
3. Check the types below.

| extension | type | why |
|---|---|---|
| `.js` | `text/javascript` | with another type the browser refuses it |
| `.wasm` | `application/wasm` | with another type the game starts slower |
| `.json` | `application/json` | |
| `.gz` | `application/octet-stream`, **without** `Content-Encoding: gzip` | the game unpacks these itself |
| `.mp3` | `audio/mpeg` | the music |
| `.webp`, `.svg`, `.jpg` | the usual image types | |

- **HTTPS** is needed for controllers and saved games in some browsers. `http://localhost` works too.
- **Caching:** files in `src/`, `engine/`, `data/` and `music/` have a hash in their name and never change: `Cache-Control: public, max-age=31536000, immutable`. `index.html`, `favicon.ico` and `assets/` keep their names: `no-cache`.
- **Errors:** never let a 404 or an error page be cached (`no-store`), and never answer a missing file with the start page.
- **Compression:** gzip for `.js`, `.css`, `.json`, `.wasm`, `.svg` and `.html`. Leave `.gz` alone.
- **Byte ranges** are not needed for the game itself. The music starts sooner with them, and Safari wants them.
- **Request limits:** a cold start asks for about 23 files, another city for about 25 more. On 429 or 503 the game waits, tells the player, and goes on.
- **Updates:** copy the new files first and `index.html` last, and keep the old files: open tabs still use them.

`tools/site/grachtenracer.conf` is a complete Nginx example with these rules.

## games.nostalgiarealm.com

| | |
|---|---|
| address | <https://games.nostalgiarealm.com/grachtenracer/> |
| folder | `/var/www/games.nostalgiarealm.com/grachtenracer`, owned by the upload account |
| route | `/etc/nginx/snippets/grachtenracer.conf`, from `tools/site/grachtenracer.conf` |
| 404 and 416 | the server's shared handlers; no `error_page` in the route |

First time: `tools/site/make-kit.sh` sends the release and the install script to the server, and the command it prints is run there once with sudo. It sets up the folder and the route, checks the game on the public address and only then places the card on Ready to Play. Later versions: `tools/deploy-website.sh`. After both: `tools/site/verify-live.sh`.
