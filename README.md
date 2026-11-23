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


Licensing
=========
The generated package contains modified GNU Screen code. GNU Screen and these
modifications are licensed under the GNU General Public License, version 3 or
later (GPL-3.0-or-later). The complete license text is retained in
`screen/screen-5.0.2/COPYING`; the `screen` submodule is an independent
repository and does not need a duplicate license file here.

The build tools are separate works: Podman is Apache-2.0, GNU Make is
GPL-3.0-or-later, and fpm is MIT. Debian and the runtime libraries installed
or required by the package have their own package-specific licenses. See the
root `LICENSE` file for the licensing boundary and redistribution notes.

When distributing the generated package, preserve GNU Screen's copyright and
license notices and provide the corresponding source or source-access
information required by GPL-3.0-or-later. Do not treat the licenses of the
build tools or dependencies as a blanket license for the root build scripts.

