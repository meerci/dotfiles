function send_file() {
  local usage="usage: send_file [-s server_address] [-p port] [-v] [-c] <files or directories>"
  local server="-l"
  local port=8123
  local vflag=''
  local OPTIND=1 OPTARG arg

  while getopts "s:p:chv" arg; do
    case $arg in
    s) server="${OPTARG}" ;;
    p) port="${OPTARG}" ;;
    v) vflag='v' ;;
    c)
      echo "try: nc -l ${port} | tar -xz -C ."
      ;;
    h | ?)
      echo $usage
      return 1
      ;;
    esac
  done

  shift $((OPTIND - 1))

  if [ $# -eq 0 ]; then
    echo $usage
    return 1
  fi

  local tar_args=(-cz"${vflag}"f -)
  [[ $OSTYPE == darwin* ]] && tar_args=(--no-xattrs --no-mac-metadata "${tar_args[@]}")

  tar "${tar_args[@]}" -- "$@" | nc "${server}" "${port}"
}

function recv_file() {
  local usage="usage: recv_file [-s server_address] [-p port] [-v] [-d save directory]"
  local server="-l"
  local directory='.'
  local port=8123
  local vflag=''
  local OPTIND=1 OPTARG arg

  while getopts "d:s:p:hv" arg; do
    case $arg in
    s) server="${OPTARG}" ;;
    p) port="${OPTARG}" ;;
    d) directory="${OPTARG}" ;;
    v) vflag='v' ;;
    h | ?)
      echo $usage
      return 1
      ;;
    esac
  done

  local nc_args=(-d)
  [[ $OSTYPE == darwin* ]] || nc_args=(--recv-only)

  nc "${nc_args[@]}" "${server}" "${port}" | tar -xz"${vflag}"C "${directory}"
}

send_file_diff() {
  local -a newer_ref files
  mkdir -p .cache
  touch .cache/.last_upload_time.1

  if [[ -e .cache/.last_upload_time ]]; then
    newer_ref=(-newer .cache/.last_upload_time)
  else
    newer_ref=()
  fi

  while IFS= read -r -d '' file; do
    files+=("$file")
    echo uploading "$file"
  done < <(
    find . -name '.*' ! -name '.' -prune -o -type f "${newer_ref[@]}" -print0
  )

  ((${#files[@]} == 0)) && return 0

  send_file "$@" "${files[@]}" || return $?

  mv .cache/.last_upload_time.1 .cache/.last_upload_time
}

alias rf='recv_file'
alias sf='send_file'
alias sfd='send_file_diff'

