#!/bin/sh

isl_m4=
for arg in "$@"; do
	case $arg in
	--isl-m4=*)
		isl_m4="${arg#*=}"
		;;
	esac
done

if [ -z "$isl_m4" ]; then
	(cd isl; ./autogen.sh)
	isl_m4=isl/m4
fi
autoreconf --no-recursive -i -I m4 -I "$isl_m4"
