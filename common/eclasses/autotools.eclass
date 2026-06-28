do_configure() {
    ./configure --prefix=/usr \
        --libdir=/usr/lib${LIBDIRSUFFIX} \
        --build=${arch}-slackware-linux
}

do_build() {
    make ${makejobs}
}

do_install() {
    make DESTDIR="${DESTDIR}" install
}
