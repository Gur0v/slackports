# slackports

An experimental ports-style build system for Slackware Linux. Clone it, build packages, get `.txz` files.

## Usage

```bash
./mkport pkg <pkgname>
```

## Commands

```
./mkport fetch <pkgname>        # download sources
./mkport extract <pkgname>      # extract into build dir
./mkport patch <pkgname>        # apply patches from files/
./mkport configure <pkgname>    # run do_configure()
./mkport build <pkgname>        # run do_build()
./mkport check <pkgname>        # run do_check() if defined
./mkport install <pkgname>      # install into DESTDIR
./mkport pkg <pkgname>          # full pipeline -> .txz
./mkport clean <pkgname>        # wipe build and DESTDIR
./mkport zap                    # nuke masterdir entirely
./mkport show <pkgname>         # print package summary
./mkport show-deps <pkgname>    # print runtime depends
./mkport show-makedepends <pkgname>
./mkport show-files <pkgname>   # list files in DESTDIR
./mkport lint <pkgname>         # validate template
./mkport update-check <pkgname> # check upstream for newer version
./mkport new-template <pkgname> # scaffold a blank template
```

## Adding a Package

```
srcpkgs/
  mypkg/
    template        # required
    files/          # optional: *.patch, slack-desc, doinst.sh
```

Minimum template:

```bash
pkgname=mypkg
version=1.0.0
revision=1
arch=x86_64
homepage="https://example.com"
short_desc="Does a thing"
license="MIT"
distfiles="https://example.com/mypkg-${version}.tar.gz"
checksum="sha256:abc123..."

do_configure() { ./configure --prefix=/usr; }
do_build()     { make ${makejobs}; }
do_install()   { make DESTDIR="${DESTDIR}" install; }
```

Use `inherit meson`, `inherit cmake`, etc. to skip writing those three functions.

## Requirements

- Slackware Linux (needs `/sbin/makepkg`)
- Build deps are your problem. slackports does not install them for you.
