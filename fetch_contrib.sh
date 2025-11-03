#!/bin/bash
set -euxo pipefail

WORKDIR=$( cd "$(dirname "${BASH_SOURCE[0]}")" ; pwd -P )
cd "$WORKDIR"

PROJECT_PATH=etcd-io/etcd
mkdir -p "./$PROJECT_PATH"
curl -L "https://github.com/$PROJECT_PATH/archive/v3.5.14.tar.gz" \
  | tar zxf - -C ./$PROJECT_PATH --strip-components=1

PROJECT_PATH=gogo/protobuf
mkdir -p "./$PROJECT_PATH"
curl -L "https://github.com/$PROJECT_PATH/archive/\
f67b8970b736e53dbd7d0a27146c8f1ac52f74e5.tar.gz" \
  | tar zxf - -C "./$PROJECT_PATH" --strip-components=1

PROJECT_PATH=googleapis/googleapis
mkdir -p "./$PROJECT_PATH"
curl -L "https://github.com/$PROJECT_PATH/archive/\
9861d15d7d6e035445538958b1a5283260f7ebd3.tar.gz" \
  | tar zxf - -C "./$PROJECT_PATH" --strip-components=1
