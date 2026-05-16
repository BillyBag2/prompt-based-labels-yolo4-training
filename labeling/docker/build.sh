#!/bin/bash

set -e

source ../../conf/conf.sh
cd docker

docker build \
    --build-arg LABELING_FROM_IMAGE=$LABELING_FROM_IMAGE \
    -t $LABELING_IMAGE .
