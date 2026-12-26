# Introduction
In this repo you will find Terraform modules used for AWS services.

## Getting started guide
If you're unfamiliar with Terraform you might want to start by reading the [getting started guilde](https://learn.hashicorp.com/terraform/getting-started/build).

## Advice using the modules
* Most modules support both 'name' and 'name_prefix'. If you use name you will get exactly the name specified and using name_prefix will give you the prefix plus a random suffix. The reason you might want to use name_prefix over name is that a deployment might fail if a specific name already exists. Therefore it's better to randomize the name using name_prefix.

## Validate Modules
* Execute `./scripts/validate_configurations.sh` to validate all modules, if you want to validate just one module, add `modules/<module_name>` at the end when running the script like this: `./scripts/validate_configurations.sh modules/api_gateway`.
