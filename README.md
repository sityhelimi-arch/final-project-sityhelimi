# Dua Belas Keluarga, Satu Sistem (`final-project-sityhelimi`)

Bootcamp Final Project by **Siti Helimi** (`sityhelimi-arch`).

## Architecture Overview
- **Region:** `ap-southeast-1` (Singapore)
- **VPC:** `devops-vpc` (`10.0.0.0/24`) with public subnet (`10.0.0.0/25`) and private subnet (`10.0.0.128/25`)
- **EC2 Instances (`t3.micro`):**
  - `web` (`10.0.0.5` in public subnet, with Elastic IP)
  - `controller` (`10.0.0.135` in private subnet)
  - `monitoring` (`10.0.0.136` in private subnet)
- **Remote State & Container Registry:** S3 bucket `devops-bootcamp-terraform-sityhelimi` and ECR repository `devops-bootcamp-ship-sityhelimi`

## Repository Layout
- `app/` — `board` and `launchpad` application source code
- `terraform/` — Terraform IaC for VPC, subnets, NAT/IGW, security groups, IAM, ECR, and EC2
- `ansible/` — Ansible configuration (`ansible.cfg`, `inventory.ini`, `playbook.yml`)
- `docker/` — Multi-stage `Dockerfile` and `docker-compose.yml` for the web application
- `monitoring/` — Prometheus scrape & alert rules (`prometheus.yml`, `alerts.yml`) and monitoring `docker-compose.yml`
- `.github/workflows/ci.yml` — Automated validation workflow

## Cost Control & Teardown
- Keep NAT Gateway, EC2 instances, and Elastic IPs **only** running during active testing and evaluation windows on pay-as-you-go accounts.
- After grading/evaluation is complete, run `terraform destroy` inside `terraform/` and remove any remaining test resources to prevent ongoing charges.
