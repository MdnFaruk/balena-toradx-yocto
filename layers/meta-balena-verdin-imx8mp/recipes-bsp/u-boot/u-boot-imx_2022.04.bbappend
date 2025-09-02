# Fix missing pkg_resources module for binman
DEPENDS += "python3-setuptools-native"

# Ensure binman has access to required Python modules
do_compile:prepend() {
    export PYTHONPATH="${STAGING_LIBDIR_NATIVE}/python3.*/site-packages:$PYTHONPATH"
}