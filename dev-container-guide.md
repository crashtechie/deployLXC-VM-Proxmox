# Terraform Development Container Guide

## Overview

This Docker Compose setup provides a consistent development environment for working on the Proxmox Terraform project. The container includes Terraform 1.5+ and all necessary tools.

## Quick Start

### 1. Prerequisites
- Docker installed and running
- Docker Compose installed
- Access to Proxmox server (for testing)

### 2. Setup Environment Variables

```bash
# Copy the example environment file
cp .env.example .env

# Edit with your Proxmox credentials
nano .env
```

Fill in your actual Proxmox API credentials:
```bash
TF_VAR_proxmox_api_url=https://192.168.1.100:8006/api2/json
TF_VAR_proxmox_api_token_id=terraform@pam!mytoken
TF_VAR_proxmox_api_token_secret=your-secret-here
TF_VAR_proxmox_tls_insecure=true
```

### 3. Start the Container

```bash
# Start the development container
docker-compose up -d

# Enter the container
docker-compose exec terraform-dev bash
```

### 4. Work in the Container

Once inside the container, you're in `/workspace/proxmox-terraform`:

```bash
# Initialize Terraform
terraform init

# Validate configuration
terraform validate

# Format code
terraform fmt

# Plan changes
terraform plan

# Apply changes
terraform apply
```

## Container Features

### Installed Tools
- **Terraform 1.5+**: Infrastructure as code
- **terraform-docs**: Generate documentation
- **tflint**: Terraform linting
- **Git**: Version control
- **Vim/Nano**: Text editors
- **jq**: JSON processing
- **curl**: HTTP client
- **Bash**: Enhanced shell

### Bash Aliases
The container includes helpful aliases:
- `tf` → `terraform`
- `tfi` → `terraform init`
- `tfp` → `terraform plan`
- `tfa` → `terraform apply`
- `tfv` → `terraform validate`
- `tff` → `terraform fmt`
- `tfs` → `terraform state list`

### Persistent Volumes
- **terraform-plugins**: Caches Terraform providers
- **terraform-history**: Preserves shell history
- **proxmox-terraform**: Your project files (read/write)

## Common Commands

### Container Management

```bash
# Start container
docker-compose up -d

# Stop container
docker-compose down

# Restart container
docker-compose restart

# View logs
docker-compose logs -f

# Enter container shell
docker-compose exec terraform-dev bash

# Run single command
docker-compose exec terraform-dev terraform version
```

### Development Workflow

```bash
# Enter container
docker-compose exec terraform-dev bash

# Inside container:
cd /workspace/proxmox-terraform

# Initialize (first time or after adding providers)
terraform init

# Format all .tf files
terraform fmt -recursive

# Validate configuration
terraform validate

# Plan changes
terraform plan

# Apply changes
terraform apply

# Destroy resources
terraform destroy
```

### Working with Modules

```bash
# Inside container, test a specific module
cd modules/lxc-container
terraform init
terraform validate

# Generate module documentation
terraform-docs markdown . > README.md
```

## File Access

### From Host Machine
All files in `./proxmox-terraform/` are accessible from your host:

```bash
# Edit files on host with your favorite editor
code proxmox-terraform/main.tf
vim proxmox-terraform/variables.tf

# Changes are immediately visible in container
```

### From Container
The container has full read/write access to `/workspace/proxmox-terraform`:

```bash
# Inside container
cd /workspace/proxmox-terraform
ls -la
vim main.tf
```

## Advanced Usage

### Custom Dockerfile

If you need additional tools:

1. Uncomment the build section in `docker-compose.override.yml`
2. Modify `Dockerfile` to add tools
3. Rebuild: `docker-compose build`

### Mount SSH Keys

To use Git with SSH:

```yaml
# In docker-compose.override.yml
volumes:
  - ~/.ssh:/root/.ssh:ro
  - ~/.gitconfig:/root/.gitconfig:ro
```

### Debug Logging

Enable Terraform debug logging:

```bash
# In .env file
TF_LOG=DEBUG
TF_LOG_PATH=/workspace/proxmox-terraform/terraform-debug.log
```

### Multiple Environments

Run different environments:

```bash
# Development
docker-compose exec terraform-dev terraform plan -var-file=environments/development/development.tfvars

# Staging
docker-compose exec terraform-dev terraform plan -var-file=environments/staging/staging.tfvars

# Production
docker-compose exec terraform-dev terraform plan -var-file=environments/production/production.tfvars
```

## Troubleshooting

### Container Won't Start

```bash
# Check Docker is running
docker ps

# Check logs
docker-compose logs terraform-dev

# Rebuild container
docker-compose down
docker-compose up -d --build
```

### Permission Issues

```bash
# Fix file permissions on host
sudo chown -R $USER:$USER proxmox-terraform/

# Or run container as your user
# Add to docker-compose.yml:
user: "${UID}:${GID}"
```

### Provider Download Fails

```bash
# Clear Terraform cache
docker-compose exec terraform-dev rm -rf .terraform
docker-compose exec terraform-dev terraform init

# Or clear the volume
docker-compose down -v
docker-compose up -d
```

### Can't Connect to Proxmox

```bash
# Test connectivity from container
docker-compose exec terraform-dev curl -k https://your-proxmox-server:8006

# Check environment variables
docker-compose exec terraform-dev env | grep TF_VAR

# Verify .env file is loaded
cat .env
```

## Security Best Practices

1. **Never commit .env file**
   - Contains sensitive credentials
   - Already in .gitignore

2. **Use API tokens, not passwords**
   - More secure than username/password
   - Can be scoped and rotated

3. **Rotate credentials regularly**
   - Update .env file
   - Restart container: `docker-compose restart`

4. **Limit container network access**
   - Container only needs access to Proxmox API
   - Consider network policies if needed

5. **Keep container updated**
   ```bash
   docker-compose pull
   docker-compose up -d
   ```

## Cleanup

### Remove Container and Volumes

```bash
# Stop and remove container
docker-compose down

# Remove volumes (clears cache and history)
docker-compose down -v

# Remove images
docker-compose down --rmi all
```

### Clean Terraform State

```bash
# Inside container
cd /workspace/proxmox-terraform
rm -rf .terraform
rm .terraform.lock.hcl
terraform init
```

## Tips and Tricks

### Keep Container Running

The container stays running with `stdin_open: true` and `tty: true`. You can attach anytime:

```bash
docker-compose exec terraform-dev bash
```

### Run Commands Without Entering Container

```bash
# Run terraform commands directly
docker-compose exec terraform-dev terraform version
docker-compose exec terraform-dev terraform plan

# Format all files
docker-compose exec terraform-dev terraform fmt -recursive
```

### Use VS Code Remote Containers

1. Install "Remote - Containers" extension
2. Open project in VS Code
3. Click "Reopen in Container"
4. Develop directly in the container

### Backup State Files

```bash
# From host
cp proxmox-terraform/terraform.tfstate proxmox-terraform/terraform.tfstate.backup

# Or use Terraform
docker-compose exec terraform-dev terraform state pull > backup.tfstate
```

## Support

For issues:
1. Check container logs: `docker-compose logs`
2. Verify .env configuration
3. Test Proxmox connectivity
4. Review Terraform logs
5. Check project documentation in `docs/`

---

**Happy Terraforming! 🚀**
