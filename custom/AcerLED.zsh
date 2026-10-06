#!/usr/bin/zsh
#
#  curl --url 'https://lenta.selmash.keenetic.link/json/si' \
#    -H 'Content-Type: application/json; charset=UTF-8' \
#    --data-raw '{"on":true}'
#
#  curl --url 'https://lenta.selmash.keenetic.link/json/si' \
#    -H 'Content-Type: application/json; charset=UTF-8' \
#    --data-raw '{"on":true}'

AcerLED() {
  local url headers brightnes

  brightnes=$1
  url='https://lenta.selmash.keenetic.link/json/si'
  headers='Content-Type: application/json; charset=UTF-8'

  function getState() {
    curl -s $url -H $headers --data-raw '{"v":true}' | jq '.state.on' | grep -q 'true'
  }

  case $brightnes in
    info)
      curl -s $url -H $headers --data-raw '{"v":true}' | jq '.state | {on, bri}'
      ;;
    '')
      if getState; then
        curl -s $url -H $headers --data-raw '{"on":false}' > /dev/null
      else
        curl -s $url -H $headers --data-raw '{"on":true}' > /dev/null
      fi
      ;;
    *)
      curl -s $url -H $headers --data-raw "{\"bri\":$brightnes}" > /dev/null
      ;;
  esac
}

_AcerLED() {
  compadd 200 80 20 info
}

compdef _AcerLED AcerLED
