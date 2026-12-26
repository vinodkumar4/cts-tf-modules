#!/usr/bin/env bash
set -o errexit
set -o pipefail
set -o nounset
# set -o xtrace

apt-get install -y dos2unix
find . -type f -print0 | xargs -0 dos2unix
no_changed_files=`git diff | (grep diff || true) | wc -l`
if [ ${no_changed_files} -ne 0 ]; then
  echo "Missing unix line ending on these files"
  git diff | grep diff | awk '{print $4}'
  exit 1
fi
