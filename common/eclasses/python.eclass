# common/eclasses/python.eclass

do_configure() { :; }

do_build() {
    python3 setup.py build 2>/dev/null \
        || python3 -m build --no-isolation --wheel
}

do_install() {
    pip install --no-deps --root "${DESTDIR}" --prefix=/usr dist/*.whl 2>/dev/null \
        || python3 setup.py install --root="${DESTDIR}" --prefix=/usr
}
