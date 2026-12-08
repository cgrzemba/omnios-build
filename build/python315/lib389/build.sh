#!/usr/bin/bash
#
# {{{ CDDL HEADER
#
# This file and its contents are supplied under the terms of the
# Common Development and Distribution License ("CDDL"), version 1.0.
# You may only use this file in accordance with the terms of version
# 1.0 of the CDDL.
#
# A full copy of the text of the CDDL should have accompanied this
# source. A copy of the CDDL is also available via the Internet at
# http://www.illumos.org/license/CDDL.
# }}}
#
# Copyright 2026 OmniOS Community Edition (OmniOSce) Association.

. ../../../lib/build.sh

PKG=library/python-3/lib389-315
PROG=lib389
VER=3.3.1
SUMMARY="library for accessing, testing, and configuring the 389 Directory Server"
DESC="$SUMMARY"

. $SRCDIR/../common.sh

# Build using the packaged setuptools/setuptools-rust, python-ldap rather than having pip
# download the build dependencies from PyPI.
PEP518OPTS+=" --no-build-isolation"

# BUILD_DEPENDS_IPS+="library/python-3/argcomplete-315"
# BUILD_DEPENDS_IPS+="library/python-3/argparse-manpage-315"
# BUILD_DEPENDS_IPS+="library/python-3/distro-315"
# BUILD_DEPENDS_IPS+="library/python-3/psutil-315"
# BUILD_DEPENDS_IPS+="library/python-3/pyasn1-315"
# BUILD_DEPENDS_IPS+="library/python-3/pyasn1-modules-315"
# BUILD_DEPENDS_IPS+="library/python-3/python-ldap-315"

init
download_source pymodules/$PROG $PROG $VER
patch_source
prep_build
python_build
make_package
clean_up

# Vim hints
# vim:ts=4:sw=4:et:fdm=marker
