# Script Usage Guide

## Introduction

This document explains how to execute the Bash scripts included in the GitHub Repository Management and Security Audit project.

The project contains six Bash scripts.

The common.sh file contains shared configuration and reusable functions.

The remaining five scripts perform individual repository auditing and access-management operations.

Before running the scripts, make sure you have completed the installation and authentication requirements described in the Installation Guide.


## 1. Prepare the Scripts

Navigate to the project directory:

```bash
cd github-audit-project
```

Make the Bash scripts executable:

```bash
chmod +x *.sh
```

This allows the scripts to be executed directly using the ./filename.sh format.

Check that the files are present:

```bash
ls -l
```

## 2. Collaborator Audit

### Purpose

The collaborator audit script retrieves information about users who have access to the target repository.

It helps administrators review repository collaborators and their effective roles.

### Execution

```bash
./collaborator_audit.sh
```

### Expected Results

The script displays available collaborator information, such as usernames and their effective repository roles.

The exact output depends on the repository configuration and the permissions available to the authenticated account.

### Troubleshooting

If the script fails:

- Check GitHub CLI authentication.
- Confirm the repository owner and name.
- Confirm that the authenticated account can access the repository.
- Check whether the required API permissions are available.


## 3. Permission Audit

### Purpose

The permission audit script examines repository collaborator permissions.

It helps administrators understand the effective access levels assigned to users.

### Execution

```bash
./permission_audit.sh
```

### Expected Results

The script displays the available permission information returned by GitHub.

The results may include repository roles or permission details, depending on the API response and the implementation.

### Troubleshooting

If permission information is missing:

- Confirm that the authenticated account has sufficient access.
- Check the GitHub API response.
- Review the permission-mapping logic.
- Consider inherited access from organization membership or teams.


## 4. Repository Inventory

### Purpose

The repository inventory script collects important information about the target GitHub repository.

### Execution

```bash
./repository_inventory.sh
```

### Expected Results

The script collects available repository information, including:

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

The exact fields depend on the information requested by the script and returned by the GitHub API.

### Troubleshooting

If information is missing:

- Verify the repository owner and name.
- Check GitHub authentication.
- Confirm repository visibility and access.
- Review the API response for errors.


## 5. Security Audit

### Purpose

The security audit script checks selected security settings available through the GitHub REST API.

### Execution

```bash
./security_audit.sh
```

### Expected Results

The script checks selected security settings, which may include:

- Dependabot vulnerability alerts
- Dependabot security updates
- Secret scanning
- Secret scanning push protection
- GitHub Advanced Security
- Private vulnerability reporting

The availability of these settings depends on the repository, GitHub plan, permissions and organization policies.

### Troubleshooting

If the script reports an error:

- Confirm that the authenticated account has the required permissions.
- Check the repository's security configuration.
- Review the GitHub API response.
- Do not automatically interpret a 404 response as proof that a security feature is disabled.


## 6. Access Management

### Purpose

The access-management script provides controlled operations for managing repository collaborators.

It supports adding and removing collaborators, subject to the permissions available to the authenticated account.

### Execution

```bash
./access_management.sh
```

### Expected Results

The script displays its available operations and guides the user through the selected action.

Depending on the operation, it may request collaborator information and permission selections or confirmation before proceeding.

### Troubleshooting

If an operation fails:

- Confirm GitHub authentication.
- Verify the repository owner and name.
- Confirm that the authenticated account has sufficient administrative permissions.
- Check the collaborator's GitHub username.
- Review the API response and audit log.

Always test access-management operations on a test repository before using them on important repositories.
