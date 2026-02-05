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
- [x] Text editor (nano, vim, VS Code, etc.)
- [x] Terminal/command line access
- [x] Git (for version control)

### Required Knowledge
- Basic understanding of Terraform
- Familiarity with HCL syntax
- Understanding of semantic versioning

### Environment Requirements
- [x] Project directory structure created (ENH0000001 completed)
- [x] Working directory: `proxmox-terraform/`
- [x] Write access to project root

### Pre-Deployment Checklist
- [x] Terraform installed on workstation
- [x] Project directory exists
- [x] Git repository initialized (optional but recommended)
- [x] Backup of current configuration (if updating existing project)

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

### Step 9: Update Changelog and Version

**Objective:** Document changes and update project version following semantic versioning

**Commands:**
```bash
# Open CHANGELOG.md
nano CHANGELOG.md
# OR
code CHANGELOG.md
```

**Changelog Entry Format:**

Add a new entry at the top of the CHANGELOG.md file following this structure:

```markdown
## [0.1.0] - YYYY-MM-DD

### Added
- Terraform version constraints (>= 1.5.0)
- Proxmox provider version pinning (~> 2.9.0)
- Provider dependency lock file (.terraform.lock.hcl)

### Changed
- N/A

### Fixed
- N/A

### Security
- N/A
```

**Semantic Versioning Guidelines:**

The project follows [Semantic Versioning 2.0.0](https://semver.org/) (MAJOR.MINOR.PATCH):

1. **MAJOR version (X.0.0)** - Incompatible API changes
   - Breaking changes to module interfaces
   - Removal of deprecated features
   - Major infrastructure redesigns
   - Example: 1.0.0 → 2.0.0

2. **MINOR version (0.X.0)** - Backward-compatible functionality
   - New features or modules added
   - New optional variables
   - Enhanced functionality
   - Example: 0.1.0 → 0.2.0

3. **PATCH version (0.0.X)** - Backward-compatible bug fixes
   - Bug fixes
   - Documentation updates
   - Security patches
   - Example: 0.1.0 → 0.1.1

**Version Decision for ENH0000002:**

Since this is a foundational setup adding new functionality (version constraints), this should be a **MINOR** version increment:
- If starting from scratch: `0.1.0` (initial development release)
- If updating existing project: Increment MINOR version (e.g., `0.1.0` → `0.2.0`)

**Pre-1.0.0 Development:**
- During initial development (0.x.x), the API is not considered stable
- Breaking changes may occur in MINOR versions
- Once stable and production-ready, release 1.0.0

**Changelog Best Practices:**

1. **Keep a Changelog Format:**
   - Use standardized sections: Added, Changed, Deprecated, Removed, Fixed, Security
   - Include date in ISO format (YYYY-MM-DD)
   - Link to enhancement documents when applicable

2. **Write for Humans:**
   - Use clear, concise language
   - Explain what changed and why it matters
   - Include migration notes for breaking changes

3. **Group Related Changes:**
   - Group by enhancement number when applicable
   - Keep related changes together

**Example Complete Changelog Entry:**

```markdown
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-02-04

### Added
- Terraform version constraints requiring >= 1.5.0 (ENH0000002)
- Proxmox provider version pinning to ~> 2.9.0 (ENH0000002)
- Provider dependency lock file for consistent installations (ENH0000002)
- Project directory structure (ENH0000001)
- Initial documentation framework

### Changed
- N/A

### Deprecated
- N/A

### Removed
- N/A

### Fixed
- N/A

### Security
- N/A

## [0.0.1] - 2026-02-01

### Added
- Initial project setup
- Basic documentation structure
```

**Validation:**
- Changelog entry is at the top of the file
- Version number follows semantic versioning
- Date is in ISO format (YYYY-MM-DD)
- Changes are categorized correctly
- Enhancement numbers are referenced

**Commit Changelog:**
```bash
# Add changelog to git
git add CHANGELOG.md

# Commit with version tag
git commit -m "docs: update changelog for v0.1.0"

# Create version tag (optional but recommended)
git tag -a v0.1.0 -m "Release version 0.1.0 - Terraform version constraints"

# Push changes and tags
git push origin main
git push origin v0.1.0
```

**Version Tagging Best Practices:**
- Always prefix tags with 'v' (e.g., v0.1.0)
- Use annotated tags (`-a`) for releases
- Include meaningful tag messages
- Push tags separately to ensure they're shared

---

## Post-Deployment Verification

### Verification Checklist
- [x] versions.tf file exists in project root
- [x] File contains correct Terraform version constraint (>= 1.5.0)
- [x] File contains correct provider configuration
- [x] `terraform init` completes successfully
- [x] Provider version is 2.9.x
- [x] .terraform.lock.hcl file is created
- [x] Files are committed to version control
- [x] CHANGELOG.md is updated with version entry
- [x] Semantic version is incremented appropriately
- [x] Version tag is created (optional)
- [x] Documentation is updated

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

### CHANGELOG.md
Add version entry following semantic versioning:
```markdown
## [0.1.0] - YYYY-MM-DD

### Added
- Terraform version constraints (>= 1.5.0)
- Proxmox provider version pinning (~> 2.9.0)
- Provider dependency lock file
```

### README.md
Add to Prerequisites section:
```markdown
- Terraform >= 1.5.0
- Proxmox Provider ~> 2.9.0
```

### Project Documentation
- [ ] Update CHANGELOG.md with version entry
- [ ] Increment semantic version appropriately
- [ ] Create version tag in git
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
- [Semantic Versioning 2.0.0](https://semver.org/)
- [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)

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
