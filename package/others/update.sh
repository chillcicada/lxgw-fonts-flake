#!/usr/bin/env nix-shell
#!nix-shell -i bash --keep GITHUB_TOKEN -p curl jq

set -euo pipefail

cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))

repos=("Pengli" "LxgwZhenKai" "kose-font" "yozai-font" "LxgwBright" "LxgwBright-Code" "LxgwMarkerGothicKR" "LxgwSeal" "975Yuan" "975Hei")

{
  for repo in "${repos[@]}"; do
    latest_release_info=$(curl -s ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/lxgw/$repo/releases/latest)

    jq --arg repo "$repo" '
      {
        ($repo): {
          version: .tag_name,
          sources: (
            .assets
            | map(
                select(.name | (endswith(".ttf") or endswith(".7z")))
                | {
                    key: .name | split(".")[0],
                    value: { url: .browser_download_url, sha256: (.digest | split(":")[1]) }
                  }
              )
            | from_entries
          )
        }
      }
    ' <<<"$latest_release_info"
  done

  marker_gothic_version=$(curl -s ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/lxgw/LxgwMarkerGothic/releases/latest | jq -r '.tag_name')
  marker_gothic_url="https://raw.githubusercontent.com/lxgw/LxgwMarkerGothic/refs/tags/${marker_gothic_version}/fonts/ttf/LXGWMarkerGothic-Regular.ttf"
  marker_gothic_hash=$(nix-prefetch-url --name "LXGWMarkerGothic-Regular-${marker_gothic_version}" "$marker_gothic_url")
  marker_gothic_hash=$(nix-hash --to-base16 --type sha256 "$marker_gothic_hash")

  cat <<EOF
{
  "LxgwMarkerGothic": {
    "version": "$marker_gothic_version",
    "sources": {
      "LXGWMarkerGothic-Regular": {
        "url": "$marker_gothic_url",
        "sha256": "$marker_gothic_hash"
      }
    }
  }
}
EOF
} | jq -s 'add' > "sources.json"
