## AWS Vending Machine

Self-service AWS Account Vending Platform built with Backstage, GitOps, GitHub Actions, Terragrunt, Terraform and AWS Organizations, using OIDC and secure account baselines.

# Requirements
- AWS root account

# Environment Bootstrapping
Open Cloudshell, upload the `bootstrap/init.yml` file and run the following command to bootstrap the infrastructure:

```bash
aws cloudformation deploy --template-file init.yml --stack-name terraform-bootstrap --capabilities CAPABILITY_NAMED_IAM
```
