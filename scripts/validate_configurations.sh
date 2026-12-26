#!/usr/bin/env bash
set -o errexit
set -o pipefail
set -o nounset

# Uncomment to add more debug logs
# set -o xtrace

modules=${1:-modules}
result_filename="validation_result.log"

export TF_PLUGIN_CACHE_DIR="/tmp/.terraform.d/plugins"
echo "Terraform plugin caching directory ${TF_PLUGIN_CACHE_DIR}"
install -d ${TF_PLUGIN_CACHE_DIR}

#export TF_LOG=debug

validate () {
    local folder=$1

    cd ${folder}

    touch $result_filename

    echo "Terraform validate ${folder}" 2>&1 | tee $result_filename
    terraform get -update
    terraform init -input=false -no-color -backend=false 2>&1 | tee -a $result_filename
    AWS_DEFAULT_REGION=eu-west-1 terraform validate -no-color 2>&1 | tee -a $result_filename

    cd -
}

tf_folders=`find ${modules} -type f -name "*.tf" | xargs -I {} dirname {} | sort -u`
for folder in $tf_folders
do
    validate "$folder"
done
wait

exit_code=0
for folder in $tf_folders
do
    if egrep -q "(Error|Warning)" $folder/$result_filename
    then
        echo "Module ${folder}"
        egrep -A 4 "(Error|Warning)" $folder/$result_filename
        echo ""
        exit_code=1
    fi
done

exit $exit_code