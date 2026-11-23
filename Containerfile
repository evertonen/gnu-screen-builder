FROM debian:trixie-slim

ARG ARCHS="amd64 arm64 riscv64"

RUN set -x && \
NATIVE_ARCH=$(dpkg --print-architecture) && \
FOREIGN_ARCHS=$(echo "$ARCHS" | sed "s/$NATIVE_ARCH//") && \
for arch in $FOREIGN_ARCHS; do dpkg --add-architecture $arch; done && \
DEBIAN_FRONTEND=noninteractive apt-get update && \
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
build-essential \
crossbuild-essential-arm64 \
automake \
autoconf \
libncurses-dev \
libtinfo-dev \
libpam0g-dev \
`# make docs dependencies` \
texlive texinfo \
`# fpm dependencies` \
ruby ruby-dev dpkg-dev && \
for arch in $FOREIGN_ARCHS; do \
    apt-get install -y --no-install-recommends \
    crossbuild-essential-$arch \
    libncurses-dev:$arch \
    libtinfo-dev:$arch \
    libpam0g-dev:$arch; \
done && \
gem install --no-document fpm

WORKDIR /work
CMD ["bash"]
