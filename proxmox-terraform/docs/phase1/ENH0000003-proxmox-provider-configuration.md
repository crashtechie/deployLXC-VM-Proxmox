# ENH0000003 - Proxmox Provider Configuration

## Overview
**Phase:** 1 - Foundation & Setup  
**Priority:** High  
**Status:** Not Started  
**Estimated Effort:** 2 hours

## Description
Create provider.tf file with Proxmox provider configuration. This establishes the connection between Terraform and the Proxmox API, enabling infrastructure management.

## Objectives
- Configure Proxmox provider with API endpoint
- Set up authentication using variables
- Configure TLS settings for local server
- Set timeout and parallelism parameters
- Enable debug logging capability

## Requirements Addressed
- Requirement 1.1: Specify Proxmox API endpoint URL
- Requirement 1.2: Include authentication credentials
- Requirement 1.4: Support TLS certificate verification options

## Implementation Details

### provider.tf Content
```hcl
provider "proxmox" {
  pm_api_url          = var.proxmox_api_url
  pm_api_token_id     = var.proxmox_api_token_id
  pm_api_token_secret = var.proxmox_api_token_secret
  pm_tls_insecure     = var.proxmox_tls_insecure
  pm_timeout          = var.proxmox_timeout
  pm_parallel         = var.proxmox_parallel
  pm_log_enable       = var.proxmox_log_enable
  pm_log_file         = var.proxmox_log_file
  pm_log_levels = {
    _default    = "debug"
    _capturelog = ""
  }
}
```

### Configuration Parameters
- **pm_api_url**: Proxmox API endpoint (e.g., "https://192.168.1.100:8006/api2/json")
- **pm_api_token_id**: API token ID (format: "user@realm!tokenname")
- **pm_api_token_secret**: API token secret value
- **pm_tls_insecure**: Skip TLS verification (true for self-signed certs)
- **pm_timeout**: API request timeout in seconds (default: 600)
- **pm_parallel**: Number of parallel API requests (default: 2)
- **pm_log_enable**: Enable debug logging (default: false)
- **pm_log_file**: Log file path (default: "terraform-plugin-proxmox.log")

## Tasks
- [ ] Create provider.tf file
- [ ] Configure provider block with all parameters
- [ ] Reference variables for all sensitive/configurable values
- [ ] Add comments explaining each parameter
- [ ] Test provider initialization
- [ ] Document provider configuration in README

## Acceptance Criteria
- provider.tf file exists in project root
- All provider parameters are configured
- Sensitive values use variables (not hardcoded)
- Provider can authenticate with Proxmox API
- `terraform init` completes successfully
- Provider configuration is documented

## Dependencies
- ENH0000001 (Project Directory Structure)
- ENH0000002 (Terraform Version Constraints)
- ENH0000004 (Authentication Variables)

## Testing
```bash
# Initialize provider
terraform init

# Validate configuration
terraform validate

# Test provider connectivity (requires variables to be set)
terraform plan
```

## Security Considerations
- Never hardcode credentials in provider.tf
- Use variables for all sensitive values
- Consider using environment variables for credentials
- Enable TLS verification in production
- Rotate API tokens regularly

## Notes
- For local development, pm_tls_insecure=true is acceptable
- For production, use valid TLS certificates
- Adjust pm_timeout based on storage performance
- Keep pm_parallel low (2-4) to avoid API overload
- Enable logging only for troubleshooting

## References
- [Proxmox Provider Documentation](https://registry.terraform.io/providers/Telmate/proxmox/latest/docs)
- [Proxmox API Documentation](https://pve.proxmox.com/pve-docs/api-viewer/)
