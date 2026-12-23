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
```

The diagram gives visitors a quick understanding of the project.

Note that this is a conceptual diagram, not an exact execution sequence. Each script can be executed independently.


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
```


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
```

### 2. Enter the project directory

```bash
cd REPOSITORY_NAME
```

### 3. Install dependencies

```bash
sudo apt update

sudo apt install gh jq git -y
```

### 4. Authenticate with GitHub

```bash
gh auth login
```

Follow the authentication instructions.

### 5. Verify authentication

```bash
gh auth status
```

### 6. Configure repository details

Open common.sh:

```bash
nano common.sh
```

Update the repository owner and repository name using the configuration format already defined in the script.

Replace the placeholders with the correct repository details.


## Usage

Make the scripts executable:

```bash
chmod +x *.sh
```

Validate Bash syntax:

```bash
for script in *.sh; do
    bash -n "$script" || exit 1
done
```

### Run Collaborator Audit

```bash
./collaborator_audit.sh
```

### Run Permission Audit

```bash
./permission_audit.sh
```

### Run Repository Inventory

```bash
./repository_inventory.sh
```

### Run Security Audit

```bash
./security_audit.sh
```

### Run Access Management

```bash
./access_management.sh
```

The access-management script provides options
to add or remove repository collaborators.


## Security Considerations

- Authenticate using GitHub CLI.
- Grant only the permissions required for the intended operations.
- Review permission selections before adding collaborators.
- Test access-management operations on a test repository first.
- Never upload Personal Access Tokens or other credentials.
- Do not commit sensitive audit logs.
- Review inherited organization and team permissions.
- Keep GitHub CLI and dependencies updated.

The project provides basic operational safeguards.
It is not a replacement for enterprise identity
and access-management controls.


## Known Limitations

- Repository access may be inherited through organization
  membership, teams or other permission sources.
- Removing direct collaborator access does not necessarily
  remove all access to an organization repository.
- Security feature availability depends on GitHub plans,
  permissions and organizational policies.
- The audit log is stored locally and is not tamper-proof.
- The scripts have not been independently validated
  against every GitHub repository configuration.

Further testing and improvements are required before
production deployment.


## Screenshots

Screenshots of successful project executions
will be added here.

The screenshots demonstrate:

- Collaborator audit results
- Permission audit results
- Repository inventory
- Security audit results
- Access-management operations


## Learning Outcomes

This project demonstrates practical experience with:

- Linux administration
- Bash scripting
- GitHub CLI
- REST API integration
- JSON processing
- Repository access management
- Security configuration auditing
- Error handling
- Operational logging

## Project Status

Learning and portfolio project.

## Disclaimer

This project is intended for educational and
portfolio purposes. Test all operations before
using them on important repositories.


## Author

GitHub: https://github.com/I-Am-Oluwabukolami

LinkedIn: https://www.linkedin.com/in/oluwabukolamiagboola
