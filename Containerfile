FROM debian:trixie-slim

RUN DEBIAN_FRONTEND=noninteractive \
apt-get update && \
apt-get install -y --no-install-recommends \
build-essential \
libncurses-dev \
libtinfo-dev \
build-essential \
libpam0g-dev \
`# make docs dependencies` \
texlive texinfo

WORKDIR /work
CMD ["bash"]
