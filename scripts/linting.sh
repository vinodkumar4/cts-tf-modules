#!/usr/bin/env bash
set -o pipefail
set -o nounset
#set -o xtrace

modules=${1:-modules}

lint () {
    local folder=$1
    cd ${folder} > /dev/null
    echo "Running linter for folder ${folder}"
    AWS_PROFILE=users_playground tflint .
    cd - > /dev/null
}

tf_folders=$(find "${modules}" -type f -print0 -name "*.tf" | xargs -0 -I {} dirname {} | sort -u | grep -v .terraform)
for folder in $tf_folders
do
    lint "$folder"
done