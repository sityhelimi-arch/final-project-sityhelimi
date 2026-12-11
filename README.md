# Dua Belas Keluarga, Satu Sistem (final-project-sityhelimi)

Bootcamp Final Project by Siti Helimi (sityhelimi-arch).

## Architecture Overview
- Region: ap-southeast-1 (Singapore)
- VPC: devops-vpc (10.0.0.0/24) with public subnet (10.0.0.0/25) and private subnet (10.0.0.128/25)
- EC2 Instances (t3.micro):
  - web (10.0.0.5 in public subnet, with Elastic IP) — runs web (shipit-web on port 3000) and cloudflared (shipit-cloudflared) in docker/docker-compose.yml
  - controller (10.0.0.135 in private subnet)
  - monitoring (10.0.0.136 in private subnet) — runs prometheus, alertmanager, and grafana privately (devops-private-sg has no public ingress)
- Remote State & Container Registry: S3 bucket devops-bootcamp-terraform-sityhelimi and ECR repository devops-bootcamp-ship-sityhelimi

## Cloudflare Tunnel Integration
- Dashboard route configured on shipit-web-tunnel (b1df3edc-b838-470f-9977-7d39983f9d2e) routing citrusy.my to http://web:3000.
- Grafana (3000), Prometheus (9090), and Alertmanager (9093) remain private without public tunnel routes.
- Token is stored locally in gitignored .env (chmod 600 .env) as CLOUDFLARED_TUNNEL_TOKEN.

### Local Compose Commands
- Start stack (once ready for evaluation): docker compose --env-file .env -f docker/docker-compose.yml up -d
- Stop stack: docker compose --env-file .env -f docker/docker-compose.yml down
- Check status/logs: docker compose --env-file .env -f docker/docker-compose.yml ps && docker compose --env-file .env -f docker/docker-compose.yml logs --tail=50 cloudflared

## Security & Cost Controls
- Public SSH (22) is restricted to 103.232.219.46/32; Node Exporter (9100) is allowed only from 10.0.0.136/32.
- Never commit .env, tfplan, *.tfstate, or credentials.
- Hold terraform apply until evaluation schedule and ap-southeast-1 pay-as-you-go costs are confirmed, and run terraform destroy immediately after evaluation.
