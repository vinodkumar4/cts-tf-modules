#!/usr/bin/env bash
set -o errexit
set -o pipefail
set -o nounset
#set -o xtrace

source_branch=$1
source_pr_branch=${2:-}

if [ "${source_branch}" != "refs/heads/master" ]; then
    replace=refs/heads/
    branch_name=${source_pr_branch/${replace}/}

    git checkout ${branch_name}

    tf_directories=`find . -type f -name "*.tf" | xargs -I {} dirname {} | (grep -v "\.terraform" || true) | sort -u`
    for dir in ${tf_directories}; do
        terraform fmt ${dir}
    done

    if [ -z "$(git diff-index HEAD)" ]; then
        # Nothing was changed
        exit 0
    fi

    git config user.email "vinodk.info@gmail.com"
    git config user.name "Vinod Kumar"

    echo "Resulting changes after formatting"

    git commit -am 'Done terraform formatting'
    git push origin ${branch_name}

    exit 1
fi
