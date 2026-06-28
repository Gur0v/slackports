# common/eclasses/perl.eclass

do_configure() {
    perl Makefile.PL PREFIX=/usr INSTALLDIRS=vendor
}

do_build() {
    make ${makejobs}
}

do_install() {
    make DESTDIR="${DESTDIR}" install
    # Slackware convention: strip .packlist and perllocal.pod
    find "${DESTDIR}" \( -name ".packlist" -o -name "perllocal.pod" \) -delete
}
