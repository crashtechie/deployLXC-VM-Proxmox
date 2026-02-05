# ENH0000004 - Authentication Variables

## Overview
**Phase:** 1 - Foundation & Setup  
**Priority:** High  
**Status:** Not Started  
**Estimated Effort:** 2 hours

## Description
Create variables.tf file with variable definitions for Proxmox authentication and provider configuration. This enables parameterization of sensitive credentials and environment-specific settings.

## Objectives
- Define variables for API URL and credentials
- Define variables for TLS and connection settings
- Mark sensitive variables appropriately
- Provide descriptions and validation rules
- Set sensible default values where appropriate

## Requirements Addressed
- Requirement 1.1: Proxmox API endpoint URL
- Requirement 1.2: Authentication credentials
- Requirement 1.4: TLS certificate verification options
- Requirement 9.2: Use variables for environment-specific values
- Requirement 9.3: Separate sensitive data from code

## Implementation Details

### variables.tf Content
```hcl
# Proxmox API Configuration
variable "proxmox_api_url" {
  description = "Proxmox API endpoint URL (e.g., https://192.168.1.100:8006/api2/json)"
  type        = string

  validation {
    condition     = can(regex("^https://", var.proxmox_api_url))
    error_message = "API URL must start with https://"
  }
}

variable "proxmox_api_token_id" {
  description = "Proxmox API token ID (format: user@realm!tokenname)"
  type        = string
  sensitive   = true

  validation {
    condition     = can(regex("^[^@]+@[^!]+![^!]+$", var.proxmox_api_token_id))
    error_message = "Token ID must be in format: user@realm!tokenname"
  }
}

variable "proxmox_api_token_secret" {
  description = "Proxmox API token secret value"
  type        = string
  sensitive   = true
}

variable "proxmox_tls_insecure" {
  description = "Skip TLS certificate verification (use true for self-signed certificates)"
  type        = bool
  default     = false
}

variable "proxmox_timeout" {
  description = "API request timeout in seconds"
  type        = number
  default     = 600

  validation {
    condition     = var.proxmox_timeout > 0 && var.proxmox_timeout <= 3600
    error_message = "Timeout must be between 1 and 3600 seconds"
  }
}

variable "proxmox_parallel" {
  description = "Number of parallel API requests"
  type        = number
  default     = 2

  validation {
    condition     = var.proxmox_parallel > 0 && var.proxmox_parallel <= 10
    error_message = "Parallel requests must be between 1 and 10"
  }
}

variable "proxmox_log_enable" {
  description = "Enable debug logging for Proxmox provider"
  type        = bool
  default     = false
}

variable "proxmox_log_file" {
  description = "Path to log file for Proxmox provider debug logs"
  type        = string
  default     = "terraform-plugin-proxmox.log"
}

# Common Infrastructure Variables
variable "target_node" {
  description = "Default Proxmox node name for resource deployment"
  type        = string
  default     = "pve"
}

variable "network_bridge" {
  description = "Default network bridge for resources"
  type        = string
  default     = "vmbr0"
}

variable "storage" {
  description = "Default storage pool for resources"
  type        = string
  default     = "local-lvm"
}
```

## Tasks
- [ ] Create variables.tf file in project root
- [ ] Define all provider authentication variables
- [ ] Define all provider configuration variables
- [ ] Define common infrastructure variables
- [ ] Add validation rules for each variable
- [ ] Mark sensitive variables with sensitive = true
- [ ] Add comprehensive descriptions
- [ ] Set appropriate default values
- [ ] Document variables in README

## Acceptance Criteria
- variables.tf file exists in project root
- All required variables are defined
- Sensitive variables are marked as sensitive
- Validation rules prevent invalid values
- Descriptions are clear and helpful
- Default values are sensible
- Variables are documented

## Dependencies
- ENH0000001 (Project Directory Structure)

## Variable Categories

### Required Variables (no defaults)
- proxmox_api_url
- proxmox_api_token_id
- proxmox_api_token_secret

### Optional Variables (with defaults)
- proxmox_tls_insecure (default: false)
- proxmox_timeout (default: 600)
- proxmox_parallel (default: 2)
- proxmox_log_enable (default: false)
- proxmox_log_file (default: "terraform-plugin-proxmox.log")
- target_node (default: "pve")
- network_bridge (default: "vmbr0")
- storage (default: "local-lvm")

## Security Considerations
- Mark all credentials as sensitive
- Never commit actual values to version control
- Use terraform.tfvars (gitignored) for values
- Consider using environment variables
- Document secure credential management

## Notes
- Validation rules help catch configuration errors early
- Sensitive variables won't appear in logs or output
- Default values should work for standard Proxmox installations
- Users can override defaults in terraform.tfvars

## References
- [Terraform Variables](https://www.terraform.io/docs/language/values/variables.html)
- [Input Variable Validation](https://www.terraform.io/docs/language/values/variables.html#custom-validation-rules)
