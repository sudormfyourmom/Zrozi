#!/bin/sh
zrozi_main() {
set -eu
umask 077
fail(){ echo "$1" >&2; exit 1; }
printf 'Zrozi • Linux\n1  Install or update a theme\n2  Remove the Zrozi-managed CSS theme\n0  Exit\nChoice: '
read -r action
case "$action" in 0) exit 0;; 1|2) ;; *) fail "Unknown option";; esac
for tool in jq curl; do command -v "$tool" >/dev/null || fail "Missing dependency $tool"; done
if [ "$action" = 1 ]; then
catalog=$(cat <<'JSON'
[{"name": "Abyss", "author": "AumGupta", "url": "https://github.com/AumGupta/abyss-jellyfin", "description": "Dark frosted glass, smooth transitions and an optional home spotlight.", "css": "https://cdn.jsdelivr.net/gh/AumGupta/abyss-jellyfin@main/abyss.css"}, {"name": "Better Jellyfin UI", "author": "tromoSM", "url": "https://github.com/tromoSM/better-jellyfin-ui", "description": "An iOS-inspired layout with animated navigation.", "css": "https://cdn.jsdelivr.net/gh/tromoSM/better-jellyfin-ui@main/theme.css"}, {"name": "Catppuccin", "author": "catppuccin", "url": "https://github.com/catppuccin/jellyfin", "description": "Four pastel palettes from Latte to Mocha.", "css": "https://jellyfin.catppuccin.com/theme.css"}, {"name": "ElegantFin", "author": "lscambo13", "url": "https://github.com/lscambo13/ElegantFin", "description": "A Jellyseerr-inspired interface. Jellyfin 12 uses the mihaif7 edition.", "jf12": "https://github.com/mihaif7/elegantfin-jf12", "css": "https://cdn.jsdelivr.net/gh/lscambo13/ElegantFin@main/Theme/ElegantFin-jellyfin-theme-build-latest-minified.css", "css12": "https://cdn.jsdelivr.net/gh/mihaif7/elegantfin-jf12@main/Theme/ElegantFin-jf12-modern-latest.css"}, {"name": "Evergarden", "author": "evergardentheme", "url": "https://github.com/evergardentheme/jellyfin", "description": "Seasonal colors. Zrozi selects Winter.", "css": "https://evergardentheme.github.io/jellyfin/evergarden-winter.css"}, {"name": "ijelly", "author": "safiyu", "url": "https://github.com/safiyu/ijelly", "description": "Six designs including Gallery and Blueprint. Zrozi selects Apple TV.", "css": "https://cdn.jsdelivr.net/gh/safiyu/ijelly@latest/ijelly.css"}, {"name": "infinitv", "author": "buesche87", "url": "https://github.com/buesche87/infinitv", "description": "Includes an experimental build for Jellyfin 12.", "css": "https://buesche87.github.io/infinitv/infinitv.css", "css12": "https://buesche87.github.io/infinitv/infinitv-dev-v12.css"}, {"name": "Jellyfish", "author": "n00bcodr", "url": "https://github.com/n00bcodr/Jellyfish", "description": "Custom colors inspired by Flow, Zesty and Ultrachromic.", "css": "https://cdn.jsdelivr.net/gh/n00bcodr/jellyfish@main/theme.css"}, {"name": "JellyThemes", "author": "kingchenc", "url": "https://github.com/kingchenc/JellyThemes", "description": "Six dark themes with a floating glass toolbar. Zrozi selects Solaris for Jellyfin 12.", "css": "https://cdn.jsdelivr.net/gh/kingchenc/JellyThemes@master/Themes/Solaris/Solaris.css", "minMajor": 12}, {"name": "Nebula", "author": "nemesbak", "url": "https://github.com/nemesbak/jellyfin-nebula", "description": "Rounded cards and violet-to-cyan accents for Jellyfin 12.", "css": "https://cdn.jsdelivr.net/gh/nemesbak/jellyfin-nebula@2/nebula.css", "minMajor": 12}, {"name": "Netflin", "author": "ahza-code", "url": "https://github.com/ahza-code/Netflin", "description": "Red accents and cinematic banners. Use the Modern layout and Auto display mode on Jellyfin 12.", "css": "https://cdn.jsdelivr.net/gh/ahza-code/Netflin@latest/Theme/Netflin.min.css", "minMajor": 12}, {"name": "NeutralFin", "author": "KartoffelChipss", "url": "https://github.com/KartoffelChipss/NeutralFin", "description": "A black and gray variation of ElegantFin.", "css": "https://cdn.jsdelivr.net/gh/KartoffelChipss/NeutralFin@latest/theme/neutralfin-minified.css"}, {"name": "Scyfin", "author": "loof2736", "url": "https://github.com/loof2736/scyfin", "description": "Custom backdrops and optional color schemes.", "css": "https://cdn.jsdelivr.net/gh/loof2736/scyfin@latest/CSS/scyfin-theme.css"}, {"name": "SleekFin", "author": "varunaditya-plus", "url": "https://github.com/varunaditya-plus/SleekFin", "description": "A server plugin with a live UI builder. Requires Jellyfin 12 and File Transformation.", "minMajor": 12}, {"name": "Ultrachromic", "author": "CTalvio", "url": "https://github.com/CTalvio/Ultrachromic", "description": "Modular styles. Zrozi selects the Monochromic preset.", "css": "https://cdn.jsdelivr.net/gh/CTalvio/Ultrachromic/presets/monochromic_preset.css"}, {"name": "Zombie", "author": "MakD", "url": "https://github.com/MakD/zombie-release", "description": "AMOLED black for Jellyfin 12. The featured banner requires Jellyfin Media Bar.", "css": "https://cdn.jsdelivr.net/gh/MakD/zombie-release@latest/zombie_revived.css", "minMajor": 12}]
JSON
)
printf '%s' "$catalog" | jq -r 'to_entries[] | "\(.key+1)  \(.value.name)  \(.value.author // "local")"'
printf 'Theme number: '
read -r number
case "$number" in ''|0*|*[!0-9]*) fail 'Invalid number';; esac
entry=$(printf '%s' "$catalog" | jq -ce --argjson n "$number" '.[$n-1]') || fail 'Theme not found.'
printf '%s' "$entry" | jq -r '.name,.description,.url'
fi
printf 'Jellyfin URL [http://localhost:8096]: '
read -r base
base=${base:-http://localhost:8096}
printf '%s\n' "$base" | grep -Eq '^(https://[a-zA-Z0-9._-]+|http://(localhost|127\.0\.0\.1|\[::1\]))(:[0-9]+)?(/[a-zA-Z0-9._~/-]*)?$' || fail 'Use HTTPS or local HTTP.'
tmp=$(mktemp -d)
tty_state=''
cleanup(){
  if [ -n "$tty_state" ]; then stty "$tty_state"; fi
  if [ -s "$tmp/key" ]; then
    curl -q -fsS --max-time 10 -H "@$tmp/key" -X POST "${base%/}/Sessions/Logout" >/dev/null || echo 'Logout failed. Check the Zrozi session in Devices.' >&2
  fi
  rm -f "$tmp"/*
  rmdir "$tmp"
}
trap cleanup EXIT
trap 'exit 1' INT TERM HUP
printf 'Jellyfin administrator username: '
IFS= read -r login
[ -n "$login" ] || fail 'Enter your username.'
printf 'Jellyfin password: '
if [ -t 0 ]; then tty_state=$(stty -g); stty -echo; fi
IFS= read -r secret
if [ -n "$tty_state" ]; then stty "$tty_state"; tty_state=''; fi
printf '\n'
auth="Authorization: MediaBrowser Client=\"Zrozi\", Device=\"Linux\", DeviceId=\"Zrozi-${tmp##*/}\", Version=\"2.2\""
token=$(printf '%s' "$secret" | jq -Rs --arg name "$login" '{Username:$name,Pw:.}' |
  curl -q -fsS --max-time 25 -H "$auth" -H 'Content-Type: application/json' --data-binary @- "${base%/}/Users/AuthenticateByName" |
  jq -er '.AccessToken | strings | select(test("^[a-zA-Z0-9_-]+$"))') || fail 'Sign-in failed. Check your server URL and credentials.'
unset secret
printf '%s, Token="%s"\n' "$auth" "$token" > "$tmp/key"
unset token
api(){
  # Jellyfin 12.4 caches named configuration by case-sensitive key and writes to "branding".
  curl -q -fsS --max-time 25 -H "@$tmp/key" -H 'Content-Type: application/json' "$@" "${base%/}/System/Configuration/branding"
}
api > "$tmp/old"
: > "$tmp/theme"
server(){
  endpoint=$1
  shift
  curl -q -fsS --max-time 90 -H "@$tmp/key" -H 'Content-Type: application/json' "$@" "${base%/}/$endpoint"
}
if [ "$action" = 1 ]; then
  version=$(curl -q -fsS --max-time 15 "${base%/}/System/Info/Public" | jq -er '.Version // .version')
  major=${version%%.*}
  case "$major" in ''|*[!0-9]*) fail 'Unknown server version';; esac
  min=$(printf '%s' "$entry" | jq -r '.minMajor // 10')
  [ "$major" -ge "$min" ] || fail "Requires Jellyfin $min or later. Detected $version."
  if [ "$(printf '%s' "$entry" | jq -r .name)" = SleekFin ]; then
    manifest=https://raw.githubusercontent.com/varunaditya-plus/SleekFin/main/manifest.json
    guid=da36c4ef-1d10-4169-8a68-26b194d5301a
    plugin_status(){
      server Plugins | jq -r --arg id "$1" '.[] | select(((.Id // .id)|ascii_downcase)==$id) | (.Status // .status)'
    }
    [ "$(plugin_status 5e87cc92-571a-4d8d-8d98-d2d4147f9f90)" = Active ] || fail 'Install and enable File Transformation first. https://www.iamparadox.dev/jellyfin/plugins/manifest.json'
    server Plugins > "$tmp/plugins"
    jq -e --arg id "$guid" 'all(.[]; ((.Id // .id)|ascii_downcase)!=$id)' "$tmp/plugins" >/dev/null || fail 'SleekFin is already installed. Check the Plugins dashboard.'
    echo "Zrozi will add $manifest and request server plugin installation. Existing CSS will stay active."
    printf 'Type YES to continue: '
    read -r ok
    [ "$ok" = YES ] || exit 0
    server Repositories > "$tmp/repos"
    if ! jq -e --arg u "$manifest" 'any(.[]; (.Url // .url)==$u)' "$tmp/repos" >/dev/null; then
      jq -e --arg u "$manifest" 'select(type=="array") + [{Name:"SleekFin",Url:$u,Enabled:true}]' "$tmp/repos" > "$tmp/added"
      server Repositories > "$tmp/check"
      cmp -s "$tmp/check" "$tmp/repos" || fail 'The repository list changed. Try again.'
      server Repositories --data-binary "@$tmp/added" >/dev/null
    fi
    server "Packages/Installed/SleekFin?assemblyGuid=$guid&repositoryUrl=$manifest" -X POST >/dev/null
    echo 'Installation requested. Check Plugins and restart Jellyfin after installation.'
    exit 0
  fi
  url=$(printf '%s' "$entry" | jq -er --argjson m "$major" 'if $m>=12 then (.css12 // .css) else .css end')
  echo "Jellyfin $version • Downloading $url"
  mime=$(curl -q -fsSL --proto '=https' --max-time 40 --max-filesize 5242880 -o "$tmp/source" -w '%{content_type}' "$url")
  case "$mime" in text/css*) ;; *) fail 'Expected a CSS response';; esac
  grep -Eq '[{]|@import' "$tmp/source" || fail 'Empty or invalid CSS.'
  # Preserve relative asset URLs and nested imports.
  printf '/* ZORZ START */\n@import url("%s");\n/* ZORZ END */' "$url" > "$tmp/theme"
fi
jq -e --arg op "$action" --rawfile css "$tmp/theme" '
  (if has("CustomCss") then "CustomCss" elif has("customCss") then "customCss" else error("Missing Custom CSS field") end) as $k |
  .[$k] |= (
    (if $op=="1" then ($css | sub("\\n+$";"")) else "" end) as $new |
    # jq splits an empty string into zero parts. Fresh servers may return null.
    if . == null or . == "" then
      if $op == "1" then $new else . end
    else
      . | gsub("/\\* ZORZA (?<tag>START|END) \\*/"; "/* ZORZ \(.tag) */") |
      split("/* ZORZ START */") as $a |
      split("/* ZORZ END */") as $b |
      if ($a|length)==1 and ($b|length)==1 then $new+.
      elif ($a|length)==2 and ($b|length)==2 and ($a[1]|contains("/* ZORZ END */")) then $new+$a[0]+$b[1]
      else error("Incomplete, reversed or duplicate Zrozi markers in Custom CSS. No changes were saved.") end
    end
  )' "$tmp/old" > "$tmp/new"
same(){ jq -e -s 'length==2 and .[0]==.[1]' "$1" "$2" >/dev/null; }
if same "$tmp/old" "$tmp/new"; then echo 'No changes needed.'; exit 0; fi
backup=$(mktemp ./Zrozi-backup-XXXXXXXX.css)
jq -j '.CustomCss // .customCss // ""' "$tmp/old" > "$backup"
echo "CSS backup saved to $backup"
api > "$tmp/check"
same "$tmp/old" "$tmp/check" || fail 'Server settings changed. Try again.'
api --data-binary "@$tmp/new" >/dev/null
api > "$tmp/check"
same "$tmp/new" "$tmp/check" || fail 'Could not verify the saved settings. Check the Jellyfin dashboard.'
echo 'Settings saved and verified. Refresh Jellyfin Web.'
}

# Parse the complete installer before reading interactive input.
if [ -n "${BASH_VERSION:-}" ] && [ -z "${BASH_SOURCE:-}" ] && [ ! -t 0 ]; then
  zrozi_main </dev/tty
else
  zrozi_main
fi
