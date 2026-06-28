do_configure() { :; }

do_build() {
    cargo build --release ${makejobs}
}

do_install() {
    # ponytail: installs bins only; ceiling: libs/completions/man need do_install() override
    local bin
    for bin in target/release/${pkgname}; do
        install -Dm755 "${bin}" "${DESTDIR}/usr/bin/${pkgname}"
    done
}
