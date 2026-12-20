# github-devops-audit

# GitHub Repository Management and Security Audit Using Bash

## Project Overview

This project is a Bash-based automation tool designed to
manage GitHub repository access and audit important repository
security settings.

It integrates with the GitHub REST API through GitHub CLI
and uses jq to process JSON responses.

The project helps DevOps engineers automate routine GitHub
repository management tasks, review collaborator permissions,
collect repository information and inspect selected security
configurations.

It also provides controlled access-management operations
for adding and removing repository collaborators.

The project was developed as a practical DevOps learning
and portfolio project.


## Project Objectives

The main objectives of this project are:

- Automate GitHub collaborator audits.
- Identify effective repository permissions.
- Collect important repository information.
- Inspect selected GitHub security settings.
- Automate collaborator access management.
- Improve operational visibility through audit logging.
- Practise Bash scripting and GitHub REST API integration.

## Technologies Used

The project uses the following tools and technologies:

| Technology | Purpose |
|---|---|
| Ubuntu Linux | Operating environment |
| Bash | Automation and scripting |
| GitHub CLI | GitHub authentication and API requests |
| GitHub REST API | Repository information and access management |
| jq | JSON processing |
| Git | Version control |
| GitHub | Source code hosting and collaboration |


## Project Features

### 1. Collaborator Audit

Retrieves users with repository access and displays
their effective repository roles.

### 2. Permission Audit

Identifies effective repository roles and available
permission information.

### 3. Repository Inventory

Collects repository information, including:

- Repository name
- Owner
- Visibility
- Default branch
- Stars
- Forks
- Open issues
- Creation date
- Last updated date
- Archived status

### 4. Security Audit

Inspects selected repository security settings, including:

- Dependabot vulnerability alerts
- Dependabot security updates
- Secret scanning
- Secret scanning push protection
- GitHub Advanced Security
- Private vulnerability reporting

### 5. Access Management

Provides controlled operations to:

- Add repository collaborators
- Select supported permission levels
- Remove direct collaborator access
- Record access-management activities


## Project Architecture

The project uses a modular Bash scripting structure.

The common.sh file contains shared configuration,
authentication checks and reusable functions.

The remaining five scripts use these shared functions
to perform their individual tasks.

```text
                 GitHub Repository
                         |
                         |
                    common.sh
                         |
          +--------------+--------------+
          |              |              |
          |              |              |
    Collaborator    Permission     Repository
       Audit          Audit         Inventory
          |
          |
     Security Audit
          |
          |
   Access Management
          |
          |
      GitHub REST API



The diagram gives visitors a quick understanding of the project.

Note that this is a conceptual diagram, not an exact execution sequence. Each script can be executed independently.

## Step 11. Document the project directory structure

Add:

```markdown
## Project Structure

```text
github-audit-project/
│
├── README.md
│
├── common.sh
├── collaborator_audit.sh
├── permission_audit.sh
├── repository_inventory.sh
├── security_audit.sh
├── access_management.sh
│
├── docs/
│   ├── installation.md
│   ├── usage.md
│   ├── security.md
│   └── screenshots/
│
├── .gitignore
│
└── LICENSE






This helps other engineers understand where to find things.

## Step 12. Add the installation section

Add this to the README:

```markdown
## Prerequisites

Before running the project, make sure you have:

- Ubuntu Linux
- Bash
- GitHub CLI
- jq
- Git

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/ORGANIZATION_NAME/REPOSITORY_NAME.git
