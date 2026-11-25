Build <https://github.com/evertonen/gnu-screen> using a Debian Trixie based
container that bears the build dependencies for multiple architectures.

Debian installation packages are the final output.
They should work on Debian based distributions like Ubuntu as well.

TODO: add support to other kinds of packages like rpm, apk, etc.

`make` and `podman` should be all one needs outside the container.

Start with `make` or `make help` to see the help message.

TODO: strip the binary and create a parallel `dbgsym` packages?
Keeping the symbols for now given the modifications are experimental,
they are useful to start debugging right away if needed.

