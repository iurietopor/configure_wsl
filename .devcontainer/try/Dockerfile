ARG BASE=ubuntu:24.04
FROM ${BASE}

# Beyond ansible and sudo, these are what a regular install has and the minimal images lack.
RUN apt-get update \
  && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    ansible sudo ca-certificates curl gnupg lsb-release python3-apt \
  && useradd --create-home --shell /bin/bash tester \
  && echo 'tester ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/tester

USER tester
ENV USER=tester ANSIBLE_LOCALHOST_WARNING=false
WORKDIR /home/tester
