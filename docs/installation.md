# Installation Guide

## 1. Required Software

The project requires the following software:

- Ubuntu Linux: Provides the operating environment.
- Bash: Runs the automation scripts.
- GitHub CLI: Handles GitHub authentication and API requests.
- jq: Processes JSON responses returned by the GitHub REST API.
- Git: Manages source code version control.

Make sure these tools are installed before running the project.


## 2. Update Ubuntu Packages

Before installing the required tools, update the Ubuntu package list.

Run:

```bash
sudo apt update
```

This retrieves the latest package information from the configured Ubuntu repositories.


## 3. Install GitHub CLI

GitHub CLI is used to authenticate with GitHub and interact with GitHub repositories from the terminal.

Install it using:

```bash
sudo apt install gh -y
```

Verify the installation:

```bash
gh --version
```

The command should display the installed GitHub CLI version.


## 4. Install jq

jq is a command-line JSON processor.

The project uses jq to extract and process information returned by the GitHub REST API.

Install jq using:

```bash
sudo apt install jq -y
```

Verify the installation:

```bash
jq --version
```

The command should display the installed jq version.


## 5. Install Git

Git is used for version control and for uploading project changes to GitHub.

Install Git using:

```bash
sudo apt install git -y
```

Verify the installation:

```bash
git --version
```

The command should display the installed Git version.


## 6. GitHub Authentication

The project uses GitHub CLI for authentication.

Run:

```bash
gh auth login
```

Follow the authentication prompts.

When asked to select an account or authentication method, follow the appropriate options for your GitHub account.

After completing authentication, verify it using:

```bash
gh auth status
```

This command displays the authentication status of GitHub CLI.

Do not store passwords, personal access tokens or other credentials directly inside the project scripts.


## 7. Repository Configuration

The scripts require the correct GitHub repository details.

Open the shared configuration file:

```bash
nano common.sh
```

Review the repository owner and repository name configuration.

Use the correct organization or account name and repository name required by the project.

Save the file after making the necessary changes.

Make sure the configuration matches the repository the scripts are intended to audit.


## 8. Permission Requirements

The authenticated GitHub account must have sufficient permissions to perform the requested operations.

Read-only audit operations require access to the relevant repository information.

Access-management operations require sufficient permission to add or remove collaborators.

Some security settings may require additional repository permissions, organization approval or an eligible GitHub plan.

Always grant the minimum permissions required for the intended operations.
