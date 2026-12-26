#!/usr/bin/env bash
set -o errexit
set -o pipefail
set -o nounset
# set -o xtrace

source_branch=$1
version=`cat version`
tagged=`git tag -l | (grep "^${version//./\.}\$" || true) | wc -l | awk '{print $1}'`

version_lines=`echo "${version}" | wc -l`
if [ ${version_lines} -ne 1 ]; then
    echo "Invalid version file: ${version}"
    echo "The version file needs to be one line"
    exit 1
fi

if [ "${source_branch}" == "refs/heads/master" ]; then
    if [ ${tagged} -eq 0 ]; then
    echo "Setting version to ${version}"
    git tag ${version}
    git push --tags
    fi
elif [ ${tagged} -ne 0 ]; then
    echo "version already exist: ${version}"
    echo "You need to bump the version to be able to merge"
    exit 2
fi