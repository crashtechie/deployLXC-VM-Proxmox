# ENH0000006 - Git Ignore Configuration

## Overview
**Phase:** 1 - Foundation & Setup  
**Priority:** High  
**Status:** Not Started  
**Estimated Effort:** 30 minutes

## Description
Create .gitignore file to exclude sensitive files, state files, and temporary files from version control. This prevents accidental commits of credentials and ensures clean repository management.

## Objectives
- Exclude Terraform state files
- Exclude sensitive variable files
- Exclude provider plugins and cache
- Exclude log files and temporary files
- Exclude OS-specific files
- Document exclusion patterns

## Requirements Addressed
- Requirement 9.1: Configuration stored in version control
- Requirement 9.3: Separate sensitive data from code

## Implementation Details

### .gitignore Content
```gitignore
# Terraform State Files
# These contain sensitive information about your infrastructure
*.tfstate
*.tfstate.*
*.tfstate.backup

# Terraform Variable Files with Secrets
# Never commit files containing actual credentials
terraform.tfvars
*.auto.tfvars
secrets.tfvars
*.secret.tfvars

# Terraform Directories
.terraform/
.terraform.lock.hcl

# Crash Log Files
crash.log
crash.*.log

# Provider Plugin Cache
.terraform.d/

# Terraform Plan Files
# May contain sensitive information
*.tfplan
*.tfplan.*

# Terraform Log Files
terraform-plugin-proxmox.log
*.log

# Environment Variable Files
.env
.env.local
.envrc

# IDE and Editor Files
.vscode/
.idea/
*.swp
*.swo
*~
.DS_Store

# Backup Files
*.bak
*.backup
*.orig

# Temporary Files
*.tmp
.temp/
tmp/

# OS-Specific Files
Thumbs.db
.DS_Store
desktop.ini

# Documentation Build Artifacts
docs/_build/
docs/.doctrees/

# Test Coverage Reports
coverage/
*.coverage
htmlcov/

# Python Virtual Environments (if using Python for testing)
venv/
env/
.venv/
__pycache__/
*.pyc
*.pyo

# Node Modules (if using JavaScript/TypeScript for testing)
node_modules/
package-lock.json
yarn.lock

# Keep Example Files
!terraform.tfvars.example
!*.example
```

## Tasks
- [ ] Create .gitignore file in project root
- [ ] Add patterns for Terraform state files
- [ ] Add patterns for sensitive variable files
- [ ] Add patterns for Terraform directories and cache
- [ ] Add patterns for log files
- [ ] Add patterns for IDE and OS files
- [ ] Add patterns for test artifacts
- [ ] Add comments explaining each section
- [ ] Test that sensitive files are ignored
- [ ] Document .gitignore in README

## Acceptance Criteria
- .gitignore file exists in project root
- All sensitive files are excluded
- State files are excluded
- Temporary files are excluded
- Example files are explicitly included
- Comments explain each section
- File follows Git best practices

## Dependencies
- ENH0000001 (Project Directory Structure)

## Testing

Verify .gitignore is working:
```bash
# Create test files
touch terraform.tfvars
touch terraform.tfstate
touch .terraform.lock.hcl

# Check git status (should not show ignored files)
git status

# Verify specific file is ignored
git check-ignore -v terraform.tfvars

# Clean up test files
rm terraform.tfvars terraform.tfstate .terraform.lock.hcl
```

## Critical Files to Exclude

### Must Exclude (Security)
- terraform.tfvars (contains credentials)
- *.tfstate (contains infrastructure details and secrets)
- *.tfstate.backup (backup of state with secrets)
- .env files (environment variables with secrets)

### Should Exclude (Cleanliness)
- .terraform/ (provider plugins, can be regenerated)
- *.log (debug logs, can be large)
- IDE files (user-specific)
- OS files (user-specific)

### Must Include (Important)
- terraform.tfvars.example (template for users)
- All .tf files (infrastructure code)
- README.md and documentation
- .gitignore itself

## Security Considerations
- Double-check that terraform.tfvars is excluded
- Verify state files are never committed
- Scan repository for accidentally committed secrets
- Use git-secrets or similar tools for additional protection
- Document what should never be committed

## Notes
- Keep .gitignore updated as project evolves
- Add comments for clarity
- Use specific patterns over wildcards when possible
- Test .gitignore with actual files
- Consider using global .gitignore for IDE files

## Recovery from Accidental Commits

If sensitive files were committed:
```bash
# Remove from history (use with caution!)
git filter-branch --force --index-filter \
  "git rm --cached --ignore-unmatch terraform.tfvars" \
  --prune-empty --tag-name-filter cat -- --all

# Or use BFG Repo-Cleaner (recommended)
bfg --delete-files terraform.tfvars

# Force push (coordinate with team!)
git push origin --force --all
git push origin --force --tags

# Rotate all exposed credentials immediately!
```

## References
- [Terraform .gitignore Template](https://github.com/github/gitignore/blob/main/Terraform.gitignore)
- [Git Documentation - gitignore](https://git-scm.com/docs/gitignore)
- [GitHub's gitignore Templates](https://github.com/github/gitignore)
