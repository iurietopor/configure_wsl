FROM mcr.microsoft.com/devcontainers/base:noble

# vim-nox has +python3, which YouCompleteMe needs; the plain vim package doesn't.
RUN apt-get update \
  && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    ansible ansible-lint yamllint shellcheck jq \
    vim-nox build-essential cmake python3-dev python3-pip \
  && rm -rf /var/lib/apt/lists/*
