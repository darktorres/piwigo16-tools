#!/bin/bash
# ------------------------------------------------------------
# If Media Pump is unable to find the location of the
# Image Magick executables, set the following environment
# variables to their respective locations.
# -------------------------------------------------------------

# export IMAGE_MAGICK_CONVERT_PATH=/usr/bin/convert
# export IMAGE_MAGICK_MOGRIFY_PATH=/usr/bin/mogrify
# export FFMPEG_PATH=/usr/bin/ffmpeg

CURRENT_LOCATION="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
java -jar ${CURRENT_LOCATION}/media-pump.jar
