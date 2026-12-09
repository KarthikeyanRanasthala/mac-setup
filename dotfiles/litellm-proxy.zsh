bws() {
  local token

  token="$(security find-generic-password -w -s 'bws-access-token' -a "$USER")" || return 1

  BWS_ACCESS_TOKEN="$token" command bws "$@"
}

my-litellm-gateway() {
  bws run \
  -- 'unset BWS_ACCESS_TOKEN;
      exec litellm --config "$HOME/.config/litellm/config.yaml" --host 127.0.0.1 --port 4000'
}
