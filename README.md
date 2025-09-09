# KiloCode Governance Export

## Purpose
This export contains reusable governance and automation framework files from KiloCode, designed to bootstrap new projects with established best practices, workflows, and tooling.

## Included Files

### .kilocode/rules/
- `memory-bank-instructions.md` - Instructions for maintaining project memory bank

### docs/
- `KiloCode-Configuration.md` - Configuration guidelines
- `KiloCode-General.md` - General KiloCode documentation
- `process-improvement-analysis.md` - Process improvement documentation

### scripts/
- `build-check.sh` - Build validation script
- `pre-deploy-check.sh` - Pre-deployment validation script

## Usage Guide

1. **Clone or initialize a new repository**
2. **Run the setup script**:
   ```bash
   ./scripts/setup.sh /path/to/new-project
   ```
   This script will copy all necessary files and create memory bank scaffolding with interview-style prompts to guide you in providing project information.
3. **Initialize memory bank**:
   - Answer the questions in the scaffolding files located in `.kilocode/rules/memory-bank/`
   - Use Kilo Code's "initialize memory bank" command to build the memory bank from your responses
4. **Adjust constitution** (if applicable):
   - Review and customize any governance documents for your project
   - Update scripts for your specific build/deploy process

## Notes
- The setup script creates scaffolding for memory bank files with interview-style prompts to help you provide project information for Kilo Code's memory bank initialization
- Customize the included files to fit your project's needs
- The export provides a solid foundation for governance and automation
