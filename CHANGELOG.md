# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Planned
- LXC container module implementation
- Virtual machine module implementation
- Multi-resource deployment support
- Property-based testing suite
- Integration tests
- Example configurations

## [0.2.0] - 2026-02-04

### Added
- Terraform version constraints requiring >= 1.5.0 (ENH0000002)
- Proxmox provider version pinning to ~> 2.9.0 (ENH0000002)
- Provider dependency lock file (.terraform.lock.hcl) for consistent installations (ENH0000002)
- ENH0000002 post-deployment report with comprehensive deployment metrics
- Version tag v0.2.0 for release tracking

### Changed
- Updated README.md Prerequisites section with Terraform and provider version requirements
- Enhanced documentation with semantic versioning guidelines

### Documentation
- Post-deployment report for ENH0000002
- Updated deployment guide with changelog and versioning section
- Version requirements clearly documented in README

## [0.1.1] - 2026-02-04

### Fixed
- Docker Compose container entrypoint configuration
  - Fixed "Terraform has no command named 'sh'" error
  - Changed entrypoint to use `/bin/sh` directly
  - Added keep-alive command for persistent container

### Changed
- Updated .gitignore with comprehensive editor and tool exclusions
  - Added Kiro AI assistant files (.kiro/, kiro.log)
  - Added extensive code editor configurations (VS Code, JetBrains, Vim, Emacs, Sublime, Atom, Eclipse, NetBeans, TextMate, Xcode)
  - Enhanced OS-specific file patterns (macOS, Windows, Linux)
- Improved .env.example with clearer structure and comments
- Streamlined .env file to match .env.example template exactly

### Added
- CHANGELOG.md with semantic versioning
- Semantic versioning documentation in README
- Version history and release schedule
- Development environment .env configuration template

## [0.1.0] - 2026-02-04

### Added
- Initial project structure and documentation
- Project README with comprehensive overview
- Detailed project plan with 10 phases
- Complete specification documents (requirements, design, tasks)
- Phase 1 enhancement records (ENH0000001-ENH0000007)
  - ENH0000001: Project directory structure
  - ENH0000002: Terraform version constraints
  - ENH0000003: Proxmox provider configuration
  - ENH0000004: Authentication variables
  - ENH0000005: Terraform variables example template
  - ENH0000006: Git ignore configuration
  - ENH0000007: Provider connectivity test
- ENH0000002 deployment guide
- Docker Compose development environment
  - Terraform 1.5+ container
  - Development tools (git, vim, terraform-docs, tflint)
  - Volume mounts for project files
  - Environment variable support
- Development container guide
- Git ignore rules for:
  - Terraform state and sensitive files
  - Docker environment files
  - Kiro AI assistant files
  - Common code editors (VS Code, JetBrains, Vim, Emacs, etc.)
  - OS-specific files
- Semantic versioning documentation
- This CHANGELOG

### Documentation
- Project overview and features
- Prerequisites and setup instructions
- Quick start guide
- Directory structure documentation
- Configuration examples
- Common commands reference
- Security best practices
- Troubleshooting guide
- Development workflow
- Docker container usage guide

### Infrastructure
- Terraform version constraint: >= 1.5.0
- Proxmox provider version: ~> 2.9.0
- Docker-based development environment
- Git version control setup

## Version History

### Version Format
This project uses [Semantic Versioning](https://semver.org/):
- **MAJOR** version for incompatible API changes
- **MINOR** version for backwards-compatible functionality additions
- **PATCH** version for backwards-compatible bug fixes

### Pre-1.0.0 Versions
- Versions 0.x.x are considered pre-release
- Breaking changes may occur between minor versions
- API is not yet stable

### Release Schedule
- **Phase 1-2**: v0.1.x - v0.2.x (Foundation and LXC module)
- **Phase 3-4**: v0.3.x - v0.4.x (VM module and multi-resource)
- **Phase 5-6**: v0.5.x - v0.6.x (State management and testing)
- **Phase 7-8**: v0.7.x - v0.8.x (Validation and organization)
- **Phase 9-10**: v0.9.x (Documentation and final testing)
- **v1.0.0**: First stable release

## Types of Changes

- **Added** - New features
- **Changed** - Changes in existing functionality
- **Deprecated** - Soon-to-be removed features
- **Removed** - Removed features
- **Fixed** - Bug fixes
- **Security** - Vulnerability fixes

## Links

- [Project Repository](https://github.com/yourusername/proxmox-terraform)
- [Issue Tracker](https://github.com/yourusername/proxmox-terraform/issues)
- [Semantic Versioning](https://semver.org/)
- [Keep a Changelog](https://keepachangelog.com/)

---

[Unreleased]: https://github.com/yourusername/proxmox-terraform/compare/v0.2.0...HEAD
[0.2.0]: https://github.com/yourusername/proxmox-terraform/compare/v0.1.1...v0.2.0
[0.1.1]: https://github.com/yourusername/proxmox-terraform/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/yourusername/proxmox-terraform/releases/tag/v0.1.0
