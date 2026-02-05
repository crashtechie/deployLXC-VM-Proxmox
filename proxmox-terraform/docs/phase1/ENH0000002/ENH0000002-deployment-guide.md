# ENH0000002 Deployment Guide - Terraform Version Constraints

## Document Information
**Enhancement:** ENH0000002 - Terraform Version Constraints  
**Phase:** 1 - Foundation & Setup  
**Deployment Date:** [To be filled]  
**Deployed By:** [To be filled]  
**Status:** Ready for Deployment

---

## Executive Summary

This deployment guide provides step-by-step instructions for implementing ENH0000002, which establishes Terraform and provider version constraints for the Proxmox infrastructure project. This enhancement ensures consistent behavior across environments and prevents breaking changes from automatic updates.

**Estimated Time:** 1 hour  
**Risk Level:** Low  
**Rollback Complexity:** Simple

---

## Prerequisites

### Required Tools
- [ ] Text editor (nano, vim, VS Code, etc.)
- [ ] Terminal/command line access
- [ ] Git (for version control)

### Required Knowledge
- Basic understanding of Terraform
- Familiarity with HCL syntax
- Understanding of semantic versioning

### Environment Requirements
- [ ] Project directory structure created (ENH0000001 completed)
- [ ] Working directory: `proxmox-terraform/`
- [ ] Write access to project root

### Pre-Deployment Checklist
- [ ] Terraform installed on workstation
- [ ] Project directory exists
- [ ] Git repository initialized (optional but recommended)
- [ ] Backup of current configuration (if updating existing project)

---

## Deployment Steps

### Step 1: Verify Terraform Installation

**Objective:** Confirm Terraform is installed and meets minimum version requirement

**Commands:**
```bash
# Check if Terraform is installed
terraform version

# Expected output should show version >= 1.5.0
# Example: Terraform v1.5.7
```

**Validation:**
- Terraform command is available
- Version is 1.5.0 or higher

**Troubleshooting:**
- If Terraform not found: Install from https://www.terraform.io/downloads
- If version too old: Upgrade Terraform to 1.5.0+
- On Linux: Use package manager or download binary
- On macOS: Use Homebrew `brew install terraform`

---

### Step 2: Navigate to Project Root

**Objective:** Ensure you're in the correct directory

**Commands:**
```bash
# Navigate to project root
cd proxmox-terraform

# Verify you're in the right location
pwd
ls -la

# You should see (or will create):
# - modules/
# - docs/
# - README.md
```

**Validation:**
- Current directory is `proxmox-terraform/`
- Directory structure matches project layout

---

### Step 3: Create versions.tf File

**Objective:** Create the version constraints file

**Commands:**
```bash
# Create versions.tf in project root
touch versions.tf

# Open in your preferred editor
nano versions.tf
# OR
vim versions.tf
# OR
code versions.tf
```

**File Content:**
```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "~> 2.9.0"
    }
  }
}
```

**Validation:**
- File `versions.tf` exists in project root
- File contains exactly the content above
- No syntax errors (proper braces, quotes, etc.)

**Explanation of Configuration:**

1. **`required_version = ">= 1.5.0"`**
   - Minimum Terraform version required
   - Allows any version 1.5.0 or higher
   - Ensures access to latest features and stability

2. **`source = "telmate/proxmox"`**
   - Official Proxmox provider from Telmate
   - Registry path: registry.terraform.io/telmate/proxmox

3. **`version = "~> 2.9.0"`**
   - Pessimistic constraint operator (~>)
   - Allows: 2.9.0, 2.9.1, 2.9.2, etc.
   - Blocks: 2.10.0, 3.0.0 (prevents breaking changes)
   - Permits patch updates for bug fixes

---

### Step 4: Verify File Syntax

**Objective:** Ensure the file is properly formatted

**Commands:**
```bash
# Format the file (auto-fixes indentation and style)
terraform fmt versions.tf

# Check if any changes were made
# If output shows "versions.tf", file was reformatted
# If no output, file was already properly formatted
```

**Validation:**
- Command completes without errors
- File is properly formatted

---

### Step 5: Initialize Terraform

**Objective:** Download and install the Proxmox provider

**Commands:**
```bash
# Initialize Terraform (downloads providers)
terraform init

# Expected output includes:
# - Initializing provider plugins...
# - Installing telmate/proxmox v2.9.x...
# - Terraform has been successfully initialized!
```

**Expected Output:**
```
Initializing the backend...

Initializing provider plugins...
- Finding telmate/proxmox versions matching "~> 2.9.0"...
- Installing telmate/proxmox v2.9.14...
- Installed telmate/proxmox v2.9.14 (self-signed, key ID ...)

Terraform has been successfully initialized!
```

**Validation:**
- Command completes successfully
- Provider is downloaded
- `.terraform/` directory is created
- `.terraform.lock.hcl` file is created

**Troubleshooting:**
- **Error: No internet connection**
  - Check network connectivity
  - Verify firewall allows HTTPS to registry.terraform.io
  
- **Error: Provider not found**
  - Verify source is correct: `telmate/proxmox`
  - Check Terraform registry is accessible
  
- **Error: Version constraint not satisfied**
  - Check available versions at registry.terraform.io
  - Adjust version constraint if needed

---

### Step 6: Verify Provider Installation

**Objective:** Confirm correct provider version is installed

**Commands:**
```bash
# Check Terraform and provider versions
terraform version

# Expected output:
# Terraform v1.5.x
# on linux_amd64
# + provider registry.terraform.io/telmate/proxmox v2.9.x
```

**Validation:**
- Terraform version is >= 1.5.0
- Proxmox provider version is 2.9.x
- Provider is listed in output

---

### Step 7: Inspect Lock File

**Objective:** Review the dependency lock file

**Commands:**
```bash
# View the lock file
cat .terraform.lock.hcl

# Or use less for easier reading
less .terraform.lock.hcl
```

**What to Look For:**
- Provider source: `registry.terraform.io/telmate/proxmox`
- Version constraint: `~> 2.9.0`
- Specific version installed (e.g., 2.9.14)
- Provider hashes for integrity verification

**Note:** This file should be committed to version control to ensure consistent provider versions across team members.

---

### Step 8: Add to Version Control

**Objective:** Commit the new file to Git

**Commands:**
```bash
# Check git status
git status

# Add versions.tf
git add versions.tf

# Add lock file (important for consistency)
git add .terraform.lock.hcl

# Commit with descriptive message
git commit -m "feat: add Terraform version constraints (ENH0000002)

- Set minimum Terraform version to 1.5.0
- Pin Proxmox provider to ~> 2.9.0
- Initialize provider and create lock file

Implements ENH0000002"

# Push to remote (if applicable)
git push origin main
```

**Validation:**
- Files are committed to repository
- Commit message is clear and descriptive
- Changes are pushed to remote (if using remote repo)

---

## Post-Deployment Verification

### Verification Checklist
- [ ] versions.tf file exists in project root
- [ ] File contains correct Terraform version constraint (>= 1.5.0)
- [ ] File contains correct provider configuration
- [ ] `terraform init` completes successfully
- [ ] Provider version is 2.9.x
- [ ] .terraform.lock.hcl file is created
- [ ] Files are committed to version control
- [ ] Documentation is updated

### Testing Commands
```bash
# Test 1: Verify file exists
test -f versions.tf && echo "✓ versions.tf exists" || echo "✗ versions.tf missing"

# Test 2: Verify Terraform can read it
terraform version

# Test 3: Verify provider is installed
terraform providers

# Test 4: Validate configuration (will fail if other files missing, that's OK)
terraform validate
```

---

## Rollback Procedure

If you need to rollback this deployment:

### Quick Rollback
```bash
# Remove versions.tf
rm versions.tf

# Remove Terraform directory
rm -rf .terraform

# Remove lock file
rm .terraform.lock.hcl

# Revert git commit (if committed)
git revert HEAD
```

### Restore from Backup
```bash
# If you created a backup
cp versions.tf.backup versions.tf

# Reinitialize
terraform init
```

---

## Troubleshooting

### Issue: Terraform Version Too Old
**Symptom:** Error message about Terraform version requirement not met

**Solution:**
```bash
# Check current version
terraform version

# Upgrade Terraform
# On Linux (download binary)
wget https://releases.hashicorp.com/terraform/1.5.7/terraform_1.5.7_linux_amd64.zip
unzip terraform_1.5.7_linux_amd64.zip
sudo mv terraform /usr/local/bin/

# On macOS (using Homebrew)
brew upgrade terraform

# Verify new version
terraform version
```

### Issue: Provider Download Fails
**Symptom:** Cannot download provider from registry

**Solution:**
```bash
# Check internet connectivity
ping registry.terraform.io

# Check firewall/proxy settings
# May need to configure HTTP_PROXY and HTTPS_PROXY

# Try manual download
terraform init -upgrade

# Clear cache and retry
rm -rf .terraform
terraform init
```

### Issue: Version Constraint Conflict
**Symptom:** Provider version doesn't match constraint

**Solution:**
```bash
# Check available versions
# Visit: https://registry.terraform.io/providers/Telmate/proxmox/

# Update constraint if needed
# Edit versions.tf and adjust version

# Reinitialize
terraform init -upgrade
```

---

## Documentation Updates

After successful deployment, update these documents:

### README.md
Add to Prerequisites section:
```markdown
- Terraform >= 1.5.0
- Proxmox Provider ~> 2.9.0
```

### Project Documentation
- [ ] Update README.md with version requirements
- [ ] Mark ENH0000002 as "Completed" in tracking
- [ ] Update deployment log with completion date
- [ ] Document any deviations from this guide

---

## Next Steps

After completing ENH0000002:

1. **Proceed to ENH0000003** - Proxmox Provider Configuration
2. **Update project status** - Mark Phase 1 progress
3. **Team notification** - Inform team of version requirements
4. **Environment setup** - Ensure all team members have correct versions

---

## References

- [Terraform Version Constraints Documentation](https://www.terraform.io/docs/language/expressions/version-constraints.html)
- [Telmate Proxmox Provider Registry](https://registry.terraform.io/providers/Telmate/proxmox/latest)
- [Terraform CLI Documentation](https://www.terraform.io/docs/cli/index.html)
- [Semantic Versioning](https://semver.org/)

---

## Deployment Sign-Off

**Deployed By:** ___________________________  
**Date:** ___________________________  
**Time:** ___________________________  
**Result:** ☐ Success  ☐ Partial  ☐ Failed  
**Notes:** ___________________________

---

**Document Version:** 1.0  
**Last Updated:** 2026-02-04  
**Next Review:** After deployment completion
