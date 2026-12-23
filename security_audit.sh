#!/bin/bash

# Load common configuration
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

echo
show_repository

echo
echo "=================================="
echo "      REPOSITORY INVENTORY"
echo "=================================="

# Verify repository access
check_repository

echo
echo "Retrieving repository information..."
echo

# Retrieve repository details
github_api_get "repos/$REPO_OWNER/$REPO_NAME" |
jq -r '
    "Repository Name:       \(.name)",
    "Repository Owner:      \(.owner.login)",
    "Description:           \(.description // "No description")",
    "Visibility:            \(.visibility // "Not available")",
    "Default Branch:        \(.default_branch)",
    "Repository URL:        \(.html_url)",
    "Stars:                 \(.stargazers_count)",
    "Forks:                 \(.forks_count)",
    "Open Issues:           \(.open_issues_count)",
    "Created At:            \(.created_at)",
    "Last Updated:          \(.updated_at)",
    "Archived:              \(.archived)",
    "Disabled:              \(.disabled)"
'

echo
echo "=================================="
echo "     INVENTORY COMPLETED"
echo "=================================="
