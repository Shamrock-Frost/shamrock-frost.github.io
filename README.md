Source for brendan.phd, served by a Cloudflare Worker with static assets (`cf/`).

The homepage is `src/index.md`, rendered by pandoc with the template and CSS
from <https://github.com/jez/pandoc-markdown-css-theme>, plus `public/css/site.css`
on top. After editing it, run

    nix run .#build

to regenerate `index.html` (`nix flake check` fails if it is stale), commit, then

    nix run .#deploy

to publish. The talk video is too big for Workers and lives in the R2 bucket
`brendan-phd-media`, at <https://media.brendan.phd/>.

GitHub Pages cannot be switched off for this repository (a user site), so it
keeps `CNAME`: that makes shamrock-frost.github.io redirect to brendan.phd.
