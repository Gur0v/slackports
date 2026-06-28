do_configure() {
    meson setup "${SRCDIR}" build --prefix=/usr
}

do_build() {
    meson compile -C build ${makejobs}
}

do_install() {
    meson install -C build --no-rebuild --destdir "${DESTDIR}"
}
