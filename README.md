Build <https://github.com/evertonen/gnu-screen> using a Debian Trixie based
container that bears the build dependencies for multiple architectures.

Debian installation packages are the final output.
They should work on Debian based distributions like Ubuntu as well.

`make` and `podman` should be all one needs outside the container.

Start with `make` or `make help` to see the help message.


Example
=======
```
$ git clone https://github.com/evertonen/gnu-screen-builder.git
...
$ cd gnu-screen-builder
$ git submodule update --init
...
$ ls -1 *.deb
ls: cannot access '*.deb': No such file or directory
$
$ make build-for-all
...
$
$ ls -1 *.deb
screen_5.0.3+evertonen1-1_amd64.deb
screen_5.0.3+evertonen1-1_arm64.deb
screen_5.0.3+evertonen1-1_riscv64.deb
$
...
$ make clean
...
```


TODOs
=====
Strip the binary and create a parallel `dbgsym` packages?
The symbols are being kept for now given the mods are experimental,
they are useful to start debugging right away if needed.

Add support to other kinds of packages like rpm, apk, etc.

Musl builds.

