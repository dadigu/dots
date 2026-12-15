# docker: Docker (Docker Desktop on macOS, the docker service on Linux), lazydocker, and
# aliases: dk (lazydocker), dkps/dkpsa, dkst (stats), dkn (names), dkip <name> (IP),
# dklf <name> [tail] (follow logs), dkex <name> [cmd] (shell in), dkpo <name> (ports).

DESCRIPTION="Docker, lazydocker (dk) and dk* container aliases"
PACKAGES_ARCH=(docker docker-compose lazydocker)
PACKAGES_BREW=(lazydocker)
PACKAGES_CASK=(docker-desktop)

on_install() {
  [[ "$DOT_OS" == arch ]] || return 0
  systemctl is-enabled --quiet docker.socket 2>/dev/null || sudo systemctl enable --now docker.socket
  id -nG "$USER" | grep -qw docker || { sudo usermod -aG docker "$USER"; info "log out and back in to use docker without sudo"; }
  return 0
}
