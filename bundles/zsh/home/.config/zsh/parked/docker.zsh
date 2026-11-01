# Docker (parked; enable with: parked)

alias dk='lazydocker'
alias dkps='docker ps'
alias dkpsa='docker ps -a'
alias dkst='docker stats --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}"'

# Names of running containers
dkn() { docker ps --format '{{.Names}}'; }

# IP addresses of running containers
dkip() {
  docker ps --format '{{.Names}}' | while read -r name; do
    printf '%s\t%s\n' "$name" "$(docker inspect --format='{{range .NetworkSettings.Networks}}{{.IPAddress}} {{end}}' "$name")"
  done | column -t
}

# Follow logs of a container by name: dklf <name> [tail=50]
dklf() {
  local id tail=${2:-50}
  id=$(docker container ls -f "name=$1" --format '{{.ID}}')
  [[ -n $id ]] || { echo "Container '$1' does not exist."; return 1 }
  [[ $tail =~ '^[1-9][0-9]*$' ]] || { echo "Invalid tail length '$tail', using 50"; tail=50 }
  docker logs -f --tail="$tail" "$id"
}

# Shell into a container, or run a command in it: dkex <name> [command…]
dkex() {
  local name=$1; shift
  if (( $# )); then docker exec -it "$name" /bin/sh -c "$*"
  else docker exec -it "$name" /bin/sh; fi
}

# Host ports of running containers
dkpo() {
  printf '%-20s\t%s\n' CONTAINER 'HOST PORTS'
  docker ps --format '{{.Names}}\t{{.Ports}}' | while IFS=$'\t' read -r name ports; do
    printf '%-20s\t%s\n' "$name:" "$(grep -oE '[0-9]+->[0-9]+' <<<"$ports" | awk -F'->' '{print $1}' | paste -sd, -)"
  done
}
