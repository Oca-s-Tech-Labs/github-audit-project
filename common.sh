#!/bin/bash

# Stop on errors, undefined variables and failed pipelines
set -Eeuo pipefail

# Locate the directory containing this script
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# GitHub repository information
REPO_OWNER="Oca-s-Tech-Labs"
REPO_NAME="github-audit-project"

# GitHub API version
API_VERSION="2022-11-28"

# Audit log location
LOG_FILE="$SCRIPT_DIR/access_management.log"

# Check whether a command is installed
require_command() {

    local command_name="$1"

    if ! command -v "$command_name" >/dev/null 2>&1; then

        echo "Error: $command_name is not installed."
        return 1

    fi
}

# Check required tools
require_command gh
require_command jq

# Check GitHub authentication
if ! gh auth status >/dev/null 2>&1; then

    echo "Error: GitHub authentication is missing."
    echo "Run: gh auth login"

    exit 1

fi

# Function to display repository information
show_repository() {

    echo "=================================="
    echo "       GITHUB REPOSITORY"
    echo "=================================="

    echo "Repository Owner: $REPO_OWNER"
    echo "Repository Name:  $REPO_NAME"

    echo "=================================="
}

# Function to make GitHub API GET requests
github_api_get() {

    local endpoint="$1"

    shift

    gh api \
        --header "X-GitHub-Api-Version: $API_VERSION" \
        "$endpoint" \
        "$@"
}

# Function to verify repository access
check_repository() {

    if ! github_api_get \
       "repos/$REPO_OWNER/$REPO_NAME" \
        --jq '.full_name' >/dev/null; then

        echo "Error: Cannot access repository."
        echo "Check repository details and permissions."

        return 1

    fi

    echo "Repository access verified."
}

# Function to write an access management audit log
write_audit_log() {

    local operation="$1"
    local username="$2"
    local permission="$3"
    local result="$4"

    printf '%s\t%s\t%s\t%s\t%s\n' \
        "$(date -u '+%Y-%m-%dT%H:%M:%SZ')" \
        "$operation" \
        "$username" \
        "$permission" \
        "$result" >> "$LOG_FILE"
}

# Function to validate a GitHub username
validate_username() {

    local username="$1"

    if [[ ! "$username" =~ ^[A-Za-z0-9]([A-Za-z0-9-]{0,37}[A-Za-z0-9])?$ ]]; then

        echo "Error: Invalid GitHub username format."
        return 1

    fi
}

# Function to display HTTP status for a GET request
github_api_status() {

    local endpoint="$1"
    local response
    local status

    if response=$(github_api_get "$endpoint" --include 2>&1); then
        :
    fi

    status=$(printf '%s\n' "$response" |
        awk 'NR == 1 {
            for (i = 1; i <= NF; i++) {
                if ($i ~ /^[0-9][0-9][0-9]$/) {
                    print $i
                    exit
                }
            }
        }')

    if [[ -z "$status" ]]; then
        echo "UNKNOWN"
    else
        echo "$status"
    fi
}

# Function to classify HTTP status
display_feature_status() {

    local feature="$1"
    local status="$2"

    case "$status" in

        200|204)
            echo "$feature: ENABLED"
            ;;

        404)
            echo "$feature: DISABLED"
            ;;

        *)
            echo "$feature: UNKNOWN (HTTP $status)"
            ;;

    esac
}
