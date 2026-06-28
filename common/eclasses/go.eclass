# common/eclasses/go.eclass

do_configure() { :; }

do_build() {
    go build -o "${pkgname}" ./...
}

do_install() {
    install -Dm755 "${pkgname}" "${DESTDIR}/usr/bin/${pkgname}"
}
