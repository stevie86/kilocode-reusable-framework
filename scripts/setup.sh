#!/bin/bash

# Setup script for KiloCode Export

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../" && pwd)"

TARGET="${1:-.}"

if [ -z "$1" ]; then
    echo "Warning: No target directory provided. Using current directory ($TARGET)."
fi

# Copy rules
mkdir -p "${TARGET}/.kilocode/rules"
cp -r "${PROJECT_ROOT}/rules/"* "${TARGET}/.kilocode/rules/"

# Copy docs
mkdir -p "${TARGET}/docs"
cp -r "${PROJECT_ROOT}/docs/"* "${TARGET}/docs/"

# Copy scripts
mkdir -p "${TARGET}/scripts"
cp -r "${PROJECT_ROOT}/scripts/"* "${TARGET}/scripts/"

# Create memory-bank directory
mkdir -p "${TARGET}/.kilocode/rules/memory-bank/"

# Create memory bank scaffolding files with interview-style prompts
cat > "${TARGET}/.kilocode/rules/memory-bank/brief.md" << EOF
# brief.md

## Project Overview
What is the main purpose of this project? What problem does it solve?

## Key Features
What are the core features or functionalities that define this project?

## Goals
What are the primary objectives and success criteria for this project?

## Scope
What is included in the project scope? What is explicitly out of scope?
EOF

cat > "${TARGET}/.kilocode/rules/memory-bank/product.md" << EOF
# product.md

## Why This Project Exists
What motivated the creation of this project? What need does it fulfill?

## Problems Solved
What specific problems or pain points does this project address?

## User Experience Goals
What should the user experience be like? How should users interact with the product?

## Value Proposition
What unique value does this project provide compared to existing solutions?
EOF

cat > "${TARGET}/.kilocode/rules/memory-bank/context.md" << EOF
# context.md

## Current Work Focus
What is the current development focus? What features or tasks are being worked on now?

## Recent Changes
What significant changes or milestones have been completed recently?

## Active Decisions
What key decisions are currently being considered or implemented?

## Next Steps
What are the immediate next steps in development? What is the roadmap?

## Current Status
What is the overall status of the project? Any blockers or challenges?
EOF

cat > "${TARGET}/.kilocode/rules/memory-bank/architecture.md" << EOF
# architecture.md

## System Architecture
What is the high-level architecture of the system? How are components organized?

## Key Technical Decisions
What are the major technical decisions that shape the architecture?

## Design Patterns
What design patterns are being used? Why were they chosen?

## Component Relationships
How do the main components interact? What are the data flows?

## Critical Implementation Paths
What are the most important or complex parts of the implementation?
EOF

cat > "${TARGET}/.kilocode/rules/memory-bank/tech.md" << EOF
# tech.md

## Technologies and Frameworks
What programming languages, frameworks, and libraries are being used?

## Development Setup
What tools and environment are required for development?

## Technical Constraints
What technical limitations or requirements must be considered?

## Dependencies
What are the key dependencies and their versions?

## Tool Usage Patterns
What development tools and workflows are established?
EOF

echo "Setup completed for ${TARGET}."