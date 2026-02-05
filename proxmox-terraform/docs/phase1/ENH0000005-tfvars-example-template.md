# ENH0000005 - Terraform Variables Example Template

## Overview
**Phase:** 1 - Foundation & Setup  
**Priority:** High  
**Status:** Not Started  
**Estimated Effort:** 1 hour

## Description
Create terraform.tfvars.example file as a template for users to configure their Proxmox connection and infrastructure settings. This file serves as documentation and a starting point for actual configuration.

## Objectives
- Provide example values for all variables
- Document expected formats and values
- Include helpful comments and explanations
- Make it easy for users to get started
- Demonstrate best practices

## Requirements Addressed
- Requirement 9.3: Separate sensitive data from code
- Requirement 9.5: Include documentation and comments

## Implementation Details

### terraform.tfvars.example Content
```hcl
# Proxmox API Configuration
# Copy this file to terraform.tfvars and fill in your actual values
# IMPORTANT: Never commit terraform.tfvars to version control!

# Proxmox API endpoint URL
# Format: https://<proxmox-host>:<port>/api2/json
# Example: https://192.168.1.100:8006/api2/json
proxmox_api_url = "https://your-proxmox-server.local:8006/api2/json"

# Proxmox API token ID
# Format: user@realm!tokenname
# Example: terraform@pam!mytoken
# To create: Datacenter > Permissions > API Tokens > Add
proxmox_api_token_id = "terraform@pam!mytoken"

# Proxmox API token secret
# This is the secret value shown when you create the API token
# IMPORTANT: Save this value - it's only shown once!
proxmox_api_token_secret = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"

# TLS Certificate Verification
# Set to true if using self-signed certificates (common for local Proxmox)
# Set to false in production with valid certificates
proxmox_tls_insecure = true

# API Timeout (seconds)
# Increase if you have slow storage or large VM/container deployments
# Default: 600 (10 minutes)
# proxmox_timeout = 600

# Parallel API Requests
# Number of simultaneous API calls to Proxmox
# Lower values reduce API load, higher values speed up deployments
# Default: 2
# proxmox_parallel = 2

# Debug Logging
# Enable detailed logging for troubleshooting
# Default: false
# proxmox_log_enable = false
# proxmox_log_file = "terraform-plugin-proxmox.log"

# Common Infrastructure Settings

# Default Proxmox node name
# This is the node where resources will be created by default
# Find your node name in Proxmox UI: Datacenter > <node-name>
target_node = "pve"

# Default network bridge
# Common values: vmbr0, vmbr1
# Check available bridges in Proxmox: Node > Network
network_bridge = "vmbr0"

# Default storage pool
# Common values: local-lvm, local, local-zfs
# Check available storage in Proxmox: Datacenter > Storage
storage = "local-lvm"

# Example: LXC Containers Configuration
# Uncomment and modify to deploy containers
# containers = {
#   web-server = {
#     hostname     = "web-server"
#     ostemplate   = "local:vztmpl/ubuntu-22.04-standard_22.04-1_amd64.tar.zst"
#     cores        = 2
#     memory       = 2048
#     disk_size    = "8G"
#     ip_address   = "192.168.1.100/24"
#     gateway      = "192.168.1.1"
#   }
# }

# Example: Virtual Machines Configuration
# Uncomment and modify to deploy VMs
# vms = {
#   app-server = {
#     name         = "app-server"
#     template     = "ubuntu-22.04-template"
#     cores        = 4
#     memory       = 4096
#     disk_size    = "32G"
#     ip_address   = "192.168.1.101"
#     gateway      = "192.168.1.1"
#   }
# }
```

## Tasks
- [ ] Create terraform.tfvars.example file
- [ ] Add all required variables with example values
- [ ] Add all optional variables (commented out)
- [ ] Include comprehensive comments and explanations
- [ ] Add instructions for creating API tokens
- [ ] Add examples for containers and VMs
- [ ] Document common values and formats
- [ ] Add security warnings

## Acceptance Criteria
- terraform.tfvars.example file exists in project root
- All variables are documented with examples
- Comments explain how to obtain values
- Format examples are clear
- Security warnings are prominent
- File is ready for users to copy and customize

## Dependencies
- ENH0000004 (Authentication Variables)

## Usage Instructions

Users should:
1. Copy terraform.tfvars.example to terraform.tfvars
2. Fill in actual values for their environment
3. Never commit terraform.tfvars to version control
4. Keep terraform.tfvars secure (contains credentials)

```bash
# Copy example to actual file
cp terraform.tfvars.example terraform.tfvars

# Edit with your values
nano terraform.tfvars

# Verify .gitignore excludes terraform.tfvars
cat .gitignore | grep terraform.tfvars
```

## Security Considerations
- Clearly mark sensitive values
- Warn against committing terraform.tfvars
- Explain API token creation process
- Recommend token rotation schedule
- Document least-privilege permissions

## Notes
- Keep examples realistic and practical
- Use placeholder values that are obviously fake
- Include common troubleshooting tips in comments
- Reference Proxmox UI locations for finding values
- Update example when adding new variables

## References
- [Terraform Input Variables](https://www.terraform.io/docs/language/values/variables.html)
- [Proxmox API Token Creation](https://pve.proxmox.com/wiki/User_Management#pveum_tokens)
