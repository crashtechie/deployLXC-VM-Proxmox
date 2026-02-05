# Proxmox Terraform Infrastructure as Code

A comprehensive Terraform solution for deploying and managing LXC containers and virtual machines on Proxmox 9.x servers. This project enables declarative infrastructure management with version control, state tracking, and idempotent operations.

## Overview

This project provides a modular, reusable Terraform configuration for automating Proxmox infrastructure deployment. It supports both LXC containers and QEMU virtual machines with full lifecycle management (create, update, destroy).

### Key Features

- **Declarative Infrastructure**: Define your infrastructure in code
- **LXC Container Support**: Deploy lightweight Linux containers
- **Virtual Machine Support**: Deploy full VMs with cloud-init
- **Modular Design**: Reusable modules for containers and VMs
- **Multi-Environment**: Separate configurations for dev/staging/production
- **State Management**: Track infrastructure state with Terraform
- **Idempotent Operations**: Safe to run multiple times
- **Property-Based Testing**: Comprehensive test coverage
- **Security Best Practices**: Credential management and access control

## Prerequisites

### Required Software
- **Terraform**: >= 1.5.0
- **Proxmox VE**: 9.x
- **Git**: For version control

### Proxmox Setup
- Proxmox VE 9.x installed and accessible
- API token created with appropriate permissions
- Storage pools configured (local-lvm, local, or custom)
- Container templates downloaded (for LXC)
- VM templates created (optional, for faster deployment)

### Required Proxmox Permissions
The API token needs these permissions:
- `VM.Allocate` - Create VMs/containers
- `VM.Config.*` - Configure resources
- `VM.Console` - Access console
- `Datastore.AllocateSpace` - Use storage
- `SDN.Use` - Use network

## Quick Start

### 1. Clone the Repository
```bash
git clone <repository-url>
cd proxmox-terraform
```

### 2. Configure Variables
```bash
# Copy example variables file
cp terraform.tfvars.example terraform.tfvars

# Edit with your Proxmox details
nano terraform.tfvars
```

### 3. Initialize Terraform
```bash
terraform init
```

### 4. Validate Configuration
```bash
terraform validate
```

### 5. Preview Changes
```bash
terraform plan
```

### 6. Apply Configuration
```bash
terraform apply
```

## Project Structure

```
proxmox-terraform/
├── modules/                      # Reusable Terraform modules
│   ├── lxc-container/           # LXC container module
│   │   ├── main.tf              # Container resource definition
│   │   ├── variables.tf         # Module input variables
│   │   ├── outputs.tf           # Module outputs
│   │   └── README.md            # Module documentation
│   └── vm/                      # Virtual machine module
│       ├── main.tf              # VM resource definition
│       ├── variables.tf         # Module input variables
│       ├── outputs.tf           # Module outputs
│       └── README.md            # Module documentation
├── environments/                 # Environment-specific configurations
│   ├── production/              # Production environment
│   │   └── production.tfvars    # Production variables
│   ├── staging/                 # Staging environment
│   │   └── staging.tfvars       # Staging variables
│   └── development/             # Development environment
│       └── development.tfvars   # Development variables
├── examples/                     # Example configurations
│   ├── basic-container/         # Simple LXC container example
│   ├── basic-vm/                # Simple VM example
│   └── multi-resource/          # Multiple resources example
├── tests/                        # Test suite
│   ├── unit/                    # Unit tests
│   ├── property/                # Property-based tests
│   └── integration/             # Integration tests
├── docs/                         # Project documentation
│   ├── PROJECT_PLAN.md          # Detailed project plan
│   └── phase1/                  # Phase 1 enhancement records
│       ├── ENH0000001-*.md      # Enhancement documentation
│       └── ...
├── .kiro/                        # Kiro spec files
│   └── specs/
│       └── proxmox-terraform-deployment/
│           ├── requirements.md   # Project requirements
│           ├── design.md        # Technical design
│           └── tasks.md         # Implementation tasks
├── main.tf                       # Root module configuration
├── variables.tf                  # Root variable definitions
├── outputs.tf                    # Root outputs
├── versions.tf                   # Terraform version constraints
├── provider.tf                   # Proxmox provider configuration
├── backend.tf                    # State backend configuration
├── terraform.tfvars.example      # Example variables (template)
├── .gitignore                    # Git ignore rules
├── README.md                     # This file
└── SECURITY.md                   # Security best practices
```

## Directory Descriptions

### `/modules`
Contains reusable Terraform modules for different resource types. Each module is self-contained with its own variables, outputs, and documentation.

### `/environments`
Environment-specific variable files for different deployment targets (dev, staging, production). Use these to maintain separate configurations.

### `/examples`
Working examples demonstrating how to use the modules. Great starting point for new users.

### `/tests`
Comprehensive test suite including unit tests, property-based tests, and integration tests.

### `/docs`
Project documentation including the detailed project plan and enhancement records for each development phase.

### `/.kiro/specs`
Specification files created using Kiro's spec-driven development workflow, including requirements, design, and implementation tasks.

## Configuration

### Authentication
Create a Proxmox API token:
1. Log into Proxmox web interface
2. Navigate to Datacenter > Permissions > API Tokens
3. Click "Add" to create a new token
4. Save the token ID and secret (shown only once!)
5. Add to terraform.tfvars

### Basic Configuration Example
```hcl
# Proxmox connection
proxmox_api_url = "https://192.168.1.100:8006/api2/json"
proxmox_api_token_id = "terraform@pam!mytoken"
proxmox_api_token_secret = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
proxmox_tls_insecure = true

# Infrastructure settings
target_node = "pve"
network_bridge = "vmbr0"
storage = "local-lvm"
```



## Usage Examples

### Deploy a Single LXC Container
```hcl
containers = {
  web-server = {
    hostname     = "web-server"
    ostemplate   = "local:vztmpl/ubuntu-22.04-standard_22.04-1_amd64.tar.zst"
    cores        = 2
    memory       = 2048
    disk_size    = "8G"
    ip_address   = "192.168.1.100/24"
    gateway      = "192.168.1.1"
  }
}
```

### Deploy a Virtual Machine
```hcl
vms = {
  app-server = {
    name         = "app-server"
    template     = "ubuntu-22.04-template"
    cores        = 4
    memory       = 4096
    disk_size    = "32G"
    ip_address   = "192.168.1.101"
    gateway      = "192.168.1.1"
  }
}
```

### Deploy Multiple Resources
```hcl
containers = {
  web-1 = { ... }
  web-2 = { ... }
}

vms = {
  db-1 = { ... }
  app-1 = { ... }
}
```

## Common Commands

```bash
# Initialize Terraform
terraform init

# Format code
terraform fmt

# Validate configuration
terraform validate

# Preview changes
terraform plan

# Apply changes
terraform apply

# Destroy all resources
terraform destroy

# Show current state
terraform state list

# Show specific resource
terraform state show proxmox_lxc.container["web-server"]
```

## Development Workflow

1. **Plan**: Review requirements and design in `.kiro/specs/`
2. **Implement**: Follow tasks in `tasks.md`
3. **Test**: Run unit and property-based tests
4. **Document**: Update README and module docs
5. **Deploy**: Apply to staging, then production

## Testing

Run the test suite:
```bash
# Unit tests
cd tests/unit
python -m pytest

# Property-based tests
cd tests/property
python -m pytest

# Integration tests
cd tests/integration
python -m pytest
```

## Security

- Never commit `terraform.tfvars` (contains credentials)
- Use API tokens instead of username/password
- Rotate API tokens regularly
- Enable TLS verification in production
- Review `SECURITY.md` for detailed guidance

## Troubleshooting

### Authentication Errors
- Verify token format: `user@realm!tokenname`
- Check token permissions in Proxmox
- Ensure token hasn't expired

### Connection Timeouts
- Check Proxmox server is running
- Verify network connectivity
- Check firewall rules (port 8006)

### TLS Certificate Errors
- Set `proxmox_tls_insecure = true` for self-signed certs
- Or install Proxmox CA certificate

See `docs/PROJECT_PLAN.md` for detailed troubleshooting.

## Contributing

1. Review requirements in `.kiro/specs/proxmox-terraform-deployment/`
2. Follow the project plan in `docs/PROJECT_PLAN.md`
3. Implement tasks from `tasks.md`
4. Write tests for new features
5. Update documentation

## Project Status

**Current Phase**: Phase 1 - Foundation & Setup  
**Status**: Planning Complete, Implementation Ready  
**Version**: 0.1.0 (Pre-release)

See `docs/PROJECT_PLAN.md` for detailed roadmap.

## Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [Proxmox Provider](https://registry.terraform.io/providers/Telmate/proxmox/latest/docs)
- [Proxmox API](https://pve.proxmox.com/pve-docs/api-viewer/)
- [Project Plan](docs/PROJECT_PLAN.md)
- [Requirements](. kiro/specs/proxmox-terraform-deployment/requirements.md)
- [Design](. kiro/specs/proxmox-terraform-deployment/design.md)

## License

[Specify your license here]

## Support

For issues and questions:
- Review documentation in `/docs`
- Check examples in `/examples`
- Review troubleshooting section above
- Open an issue in the repository

---

**Built with Terraform and Proxmox VE**
