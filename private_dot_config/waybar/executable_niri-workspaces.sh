#!/usr/bin/env bash
# niri のワークスペースを waybar に表示する (waybar のバージョンに依存しないよう自前で描画)
# niri msg event-stream の 1 行ごとに再描画する

render() {
    niri msg -j workspaces | jq -c '
        map(select(.name != null or .active_window_id != null or .is_active))
        | sort_by(.output, .idx)
        | map((.name // (.idx | tostring)) as $l
            | if .is_focused then "<span background=\"#8fa1b3\" foreground=\"#2E3647\"> \($l) </span>"
              elif .is_active then "<span foreground=\"#c0c5ce\" underline=\"single\"> \($l) </span>"
              else "<span foreground=\"#65737e\"> \($l) </span>" end)
        | {text: join("")}'
}

render
niri msg event-stream | while read -r _; do
    render
done
