do_configure() {
    cmake -B build -S "${SRCDIR}" \
        -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_INSTALL_PREFIX=/usr
}

do_build() {
    cmake --build build ${makejobs}
}

do_install() {
    DESTDIR="${DESTDIR}" cmake --install build
}
