#!/bin/sh

# convert image to jpeg, width defaults to 1000, quality defaults to 95
#   ./convert.sh image input.heic        -> input.jpeg
#   ./convert.sh image input.heic 800
# convert video to mp4, width defaults to 1000
#   ./convert.sh video input.mov         -> input.mp4
#   ./convert.sh video input.mov 800

set -e

usage() {
	printf "usage: %s image|video <input> [size]\n" "$0" >&2
	exit 1
}

if [ $# -lt 2 ] || [ $# -gt 3 ]; then
	usage
fi

input=$2
filename=${input%.*}
size=${3:-1000}

case "$1" in
image)
	magick "$input" -resize "$size" -quality 95 "${filename}.jpeg"
	;;
video)
	ffmpeg -i "$input" -vf "scale=${size}:-2" -c:v libx264 -crf 23 -pix_fmt yuv420p -c:a aac -movflags +faststart "${filename}.mp4"
	;;
*)
	usage
	;;
esac
