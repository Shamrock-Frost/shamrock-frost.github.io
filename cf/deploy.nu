# Publish brendan.phd (a Cloudflare Worker with static assets). Run it as `nix run .#deploy`
# from the repository root, which puts wrangler on PATH. Wrangler's login is the OAuth one in
# ~/.config/.wrangler (account brendan@murphnduff.org), shared with mathbbf.one.
#
# The published files are the committed ones in `published` below, copied into cf/dist; the
# sources (src/, notes/, the flake) stay out. index.html must be current: run `nix run .#build`
# and commit first, and `nix flake check` says if you forgot.

const here = path self .
const root = path self ..

const published = [index.html public pdfs lean BIKES style.css GMail.png GitHub.png LinkedIn.png]

def main [--dry-run] {
  let dirty = (^git -C $root status --porcelain -- ...$published | str trim)
  if $dirty != "" {
    error make {msg: $"deploy.nu: uncommitted changes in published files:\n($dirty)"}
  }
  let dist = ($here | path join dist)
  rm -rf $dist
  mkdir $dist
  for p in $published {
    cp -r ($root | path join $p) $dist
  }
  cd $here
  with-env {WRANGLER_SEND_METRICS: "false"} {
    if $dry_run {
      ^wrangler deploy --dry-run
    } else {
      ^wrangler deploy
    }
  }
}
