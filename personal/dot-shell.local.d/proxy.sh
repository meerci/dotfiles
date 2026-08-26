proxy_host=${proxy_host:-localhost}
proxy_port=${proxy_port:-7890}

function proxy() {
  export https_proxy="http://${proxy_host}:${proxy_port}"
  export http_proxy="http://${proxy_host}:${proxy_port}"
  export all_proxy="http://${proxy_host}:${proxy_port}"
  git config --global http.https://github.com.proxy socks5://${proxy_host}:${proxy_port}
  echo ok
}

function noproxy() {
  export https_proxy=
  export http_proxy=
  export all_proxy=
  git config --unset --global http.https://github.com.proxy
}

