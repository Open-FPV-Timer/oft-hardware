#!/usr/bin/env bash
# Export the STLs and preview images into out/, using the official OpenSCAD container.
#   ./build.sh [-D 'name=value' ...]      extra arguments go to every openscad call
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT="${OUT:-out}"
mkdir -p "${HERE}/${OUT}"
scad() {
    docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -v "${HERE}:/work" -w /work \
        "${OPENSCAD_IMAGE:-openscad/openscad:dev}" openscad --backend=manifold -q "$@"
}
IMG=(--imgsize=1600,1100 --colorscheme=Tomorrow --render)

# name, then the settings that make it
parts=(
    "body|part=\"body\""
    "lid-countersunk|part=\"lid\";lid_style=\"countersunk\""
    "lid-socket-cap|part=\"lid\";lid_style=\"cap\""
)
for entry in "${parts[@]}"; do
    name="${entry%%|*}"
    scad "$@" -D "${entry#*|}" -o "${OUT}/${name}.stl" case.scad
    scad "$@" -D "${entry#*|}" "${IMG[@]}" --viewall --autocenter -o "${OUT}/part-${name}.png" case.scad
done

C=26,25,10   # camera: look-at x,y,z then rotation x,y,z then distance
scad "$@" "${IMG[@]}" --camera=$C,60,0,35,400 -o "${OUT}/assembly.png" case.scad
scad "$@" "${IMG[@]}" --camera=$C,60,0,35,400 -D show_lid=false -o "${OUT}/assembly-open.png" case.scad
scad "$@" "${IMG[@]}" --camera=$C,60,0,35,480 -D explode=30 -o "${OUT}/exploded.png" case.scad
scad "$@" "${IMG[@]}" --camera=$C,60,0,35,400 -D 'lid_style="cap"' -o "${OUT}/assembly-socket-cap.png" case.scad
scad "$@" "${IMG[@]}" --camera=$C,120,0,215,400 -o "${OUT}/underside.png" case.scad
scad "$@" "${IMG[@]}" --camera=$C,120,0,215,440 -D pole=21.34 -o "${OUT}/on-pole.png" case.scad
scad "$@" "${IMG[@]}" --camera=40,25,14,65,0,115,340 -o "${OUT}/far-end-usb.png" case.scad
scad "$@" "${IMG[@]}" --camera=$C,90,0,90,320 --projection=o -D pole=21.34 -o "${OUT}/end-far.png" case.scad
scad "$@" "${IMG[@]}" --camera=$C,90,0,270,320 --projection=o -o "${OUT}/end-ethernet.png" case.scad
scad "$@" "${IMG[@]}" --camera=$C,90,0,0,360 --projection=o -o "${OUT}/side.png" case.scad
scad "$@" "${IMG[@]}" --camera=$C,0,0,0,360 --projection=o -D show_lid=false -o "${OUT}/top-open.png" case.scad
scad "$@" "${IMG[@]}" --camera=$C,0,0,0,360 --projection=o -o "${OUT}/top-lid.png" case.scad

# interference checks: each pair must share less than 0.5 mm3
checks=(
    "body-lid-countersunk|check_n=0;lid_style=\"countersunk\""
    "body-lid-socket-cap|check_n=0;lid_style=\"cap\""
    "case-electronics|check_n=1"
    "case-electronics-socket-cap|check_n=1;lid_style=\"cap\""
)
fail=0
for entry in "${checks[@]}"; do
    rm -f "${HERE}/${OUT}/.check.stl"
    scad "$@" -D 'part="check"' -D "${entry#*|}" --export-format=binstl -o "${OUT}/.check.stl" case.scad 2>/dev/null || true
    vol=$(python3 - "${HERE}/${OUT}/.check.stl" <<'PY'
import os, struct, sys
f = sys.argv[1]
vol = 0.0
if os.path.exists(f):
    b = open(f, "rb").read()
    for i in range(struct.unpack("<I", b[80:84])[0]):
        a, p, c = (struct.unpack("<3f", b[96 + i * 50 + k * 12:108 + i * 50 + k * 12]) for k in range(3))
        vol += (a[0] * (p[1] * c[2] - p[2] * c[1]) - a[1] * (p[0] * c[2] - p[2] * c[0]) + a[2] * (p[0] * c[1] - p[1] * c[0])) / 6
print(f"{abs(vol):.2f}")
PY
)
    echo "check ${entry%%|*}: ${vol} mm3"
    python3 -c "import sys; sys.exit(0 if float('$vol') >= 0.5 else 1)" && fail=1
done
rm -f "${HERE}/${OUT}/.check.stl"
docker run --rm -v "${HERE}:/work" -w /work "${OPENSCAD_IMAGE:-openscad/openscad:dev}" openscad -o /tmp/x.stl case.scad 2>&1 | grep ECHO || true
# the pictures the README shows
mkdir -p "${HERE}/pictures"
for f in assembly exploded underside on-pole end-far far-end-usb top-open top-lid part-lid-countersunk part-lid-socket-cap; do cp "${HERE}/${OUT}/${f}.png" "${HERE}/pictures/"; done
[ "$fail" = 0 ] && echo "interference checks: all clear" || echo "INTERFERENCE FOUND"
exit $fail
