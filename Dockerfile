FROM debian:latest

RUN apt-get update && apt-get install -y build-essential locales neovim libncurses-dev man autoconf tmux btop

RUN sed -i 's/# en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen && locale-gen

ENV LANG=en_US.UTF-8

COPY zshrc /root/.zshrc

COPY env /env

COPY zsh /src

RUN cd /src && ./Util/preconfig && CFLAGS=-g LDFLAGS=-g ./configure --enable-zsh-debug
