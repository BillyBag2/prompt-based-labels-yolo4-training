#!/bin/bash

set -e

source ../../conf/conf.sh

docker run --rm \
    -it \
    --gpus all \
    $LABELING_IMAGE bash
