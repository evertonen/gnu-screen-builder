FROM debian:trixie-slim

RUN DEBIAN_FRONTEND=noninteractive \
apt-get update && \
apt-get install -y --no-install-recommends \
build-essential \
automake \
autoconf \
libncurses-dev \
libtinfo-dev \
build-essential \
libpam0g-dev \
`# make docs dependencies` \
texlive texinfo \
`# fpm dependencies` \
ruby ruby-dev dpkg-dev && \
gem install --no-document fpm

WORKDIR /work
CMD ["bash"]
