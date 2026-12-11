# Stage 06: Declarative Infrastructure as Code (IaC) with Terraform

## Objective
Provision the complete multi-container application network, custom Docker image build, and Nginx reverse proxy declaratively using HashiCorp Terraform.

## Key DevOps Practices Applied
- Declarative Provisioning: Replaced manual imperative deployment commands with version-controlled HCL (`main.tf`) defining the desired infrastructure state.
- Execution Plan Verification: Uses `terraform plan` to preview resource additions, modifications, or replacements prior to execution.
- State Hygiene: Excluded `.terraform/` binaries and `*.tfstate` files via `.gitignore` to prevent repository bloat and accidental secret exposure.

## How to Run
    cd stage-06-terraform-iac
    terraform init
    terraform plan
    terraform apply -auto-approve

## Verification
    terraform state list
    curl http://localhost:8090/health

## Cleanup
    terraform destroy -auto-approve
