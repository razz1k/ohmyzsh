#!/usr/bin/zsh
#
#  curl --url 'https://lenta.selmash.keenetic.link/json/si' \
#    -H 'Content-Type: application/json; charset=UTF-8' \
#    --data-raw '{"on":true}'
#
#  curl --url 'https://lenta.selmash.keenetic.link/json/si' \
#    -H 'Content-Type: application/json; charset=UTF-8' \
#    --data-raw '{"on":false}'
#
#  curl --url 'https://lenta.selmash.keenetic.link/json/si' \
#    -H 'Content-Type: application/json; charset=UTF-8' \
#    --data-raw '{"bri":200}'
#
#  curl --url 'https://lenta.selmash.keenetic.link/json/si' \
#    -H 'Content-Type: application/json; charset=UTF-8' \
#    --data-raw '{"bri":80}'
#


AcerLED() {
  local url='https://lenta.selmash.keenetic.link/json/si'
  local headers='Content-Type: application/json; charset=UTF-8'
  local arg=$1

  req() {
    curl -s "$url" -H "$headers" --data-raw "$1"
  }

  getState() {
    req '{"v":true}' | jq -e '.state.on' >/dev/null
  }

  case $arg in
    info)
      req '{"v":true}' | jq '.state | {on, bri}'
      ;;
    '')
      if getState; then
        req '{"on":false}' >/dev/null
      else
        req '{"on":true}' >/dev/null
      fi
      ;;
    *)
      req "{\"bri\":$arg}" >/dev/null
      ;;
  esac
}

_AcerLED() {
  compadd 200 80 20 info
}

compdef _AcerLED AcerLED
