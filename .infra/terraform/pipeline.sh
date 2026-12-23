#!/usr/bin/env bash
# Terraform and deploy steps of azure-pipelines.yml.
#
#   pipeline.sh plan    shows what would change in Azure
#   pipeline.sh apply   makes those changes
#   pipeline.sh deploy  switches the Web App to the image built in this run
#
# Azure DevOps passes pipeline variables as environment variables in capitals: projectName -> PROJECTNAME
set -euo pipefail

MODE="${1:?usage: pipeline.sh plan|apply|deploy}"
cd "$(dirname "$0")"

for name in subscriptionId resourceGroupName containerRegistryName containerRegistryResourceGroup \
    tfStateResourceGroup tfStateStorageAccount tfStateContainer; do
    env_name="${name^^}"
    if [[ -z "${!env_name:-}" ]]; then
        echo "##vso[task.logissue type=error]Pipeline variable $name is not set. See \"Deploy to Azure\" in the README."
        exit 1
    fi
done

# Install Terraform
TF_DIR="$AGENT_TOOLSDIRECTORY/terraform/$TERRAFORMVERSION"
if [[ ! -x "$TF_DIR/terraform" ]]; then
    mkdir -p "$TF_DIR"
    curl -sSfL -o "$TF_DIR/terraform.zip" "https://releases.hashicorp.com/terraform/$TERRAFORMVERSION/terraform_${TERRAFORMVERSION}_linux_amd64.zip"
    unzip -o -q "$TF_DIR/terraform.zip" terraform -d "$TF_DIR"
fi
export PATH="$TF_DIR:$PATH"

export TF_IN_AUTOMATION=true
export TF_VAR_subscription_id="$SUBSCRIPTIONID"
export TF_VAR_resource_group_name="$RESOURCEGROUPNAME"
export TF_VAR_container_registry_name="$CONTAINERREGISTRYNAME"
export TF_VAR_container_registry_resource_group="$CONTAINERREGISTRYRESOURCEGROUP"
export TF_VAR_project_name="$PROJECTNAME"
export TF_VAR_environment="$TARGETENVIRONMENT"
export TF_VAR_mysql_client_ips="${MYSQL_CLIENT_IPS:-none}"

# Every project and environment has its own state file
terraform init -input=false \
    -backend-config="resource_group_name=$TFSTATERESOURCEGROUP" \
    -backend-config="storage_account_name=$TFSTATESTORAGEACCOUNT" \
    -backend-config="container_name=$TFSTATECONTAINER" \
    -backend-config="key=$PROJECTNAME-$TARGETENVIRONMENT.tfstate"

case "$MODE" in
plan)
    # Exit code 0 = nothing to change, 2 = changes, anything else = error
    exit_code=0
    terraform plan -input=false -var-file="$TARGETENVIRONMENT.tfvars" -detailed-exitcode -out=tfplan || exit_code=$?
    case "$exit_code" in
    0) echo "##vso[task.setvariable variable=hasChanges;isOutput=true]false" ;;
    2) echo "##vso[task.setvariable variable=hasChanges;isOutput=true]true" ;;
    *) exit "$exit_code" ;;
    esac

    # Shows the plan in the Extensions tab of the run, for whoever approves it. Terraform hides the passwords.
    summary="$AGENT_TEMPDIRECTORY/Terraform plan.md"
    {
        echo '```'
        terraform show -no-color tfplan
        echo '```'
    } >"$summary"
    echo "##vso[task.uploadsummary]$summary"

    echo "Current values:"
    terraform output
    ;;

apply)
    # Plans again instead of using the file from the plan step, because that file contains the passwords
    terraform apply -input=false -auto-approve -var-file="$TARGETENVIRONMENT.tfvars"
    ;;

deploy)
    web_app="$(terraform output -raw web_app_name)"
    image="$CONTAINERREGISTRYNAME.azurecr.io/$PROJECTNAME:$TARGETENVIRONMENT-$BUILD_BUILDID"
    az webapp config set --resource-group "$RESOURCEGROUPNAME" --name "$web_app" \
        --linux-fx-version "DOCKER|$image" --output none
    echo "$web_app now runs $image. It is live in a few minutes, when the new container has started."
    ;;

*)
    echo "Unknown mode: $MODE"
    exit 1
    ;;
esac
