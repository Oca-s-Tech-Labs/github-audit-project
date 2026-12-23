#!/bin/bash

# Load common configuration
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

echo
show_repository

echo
echo "=================================="
echo "       COLLABORATOR AUDIT"
echo "=================================="

# Verify repository access
check_repository

echo
echo "Retrieving repository collaborators..."
echo

# Retrieve all collaborator pages!
github_api_get \
    "repos/$REPO_OWNER/$REPO_NAME/collaborators?per_page=100" \
    --paginate |
jq -s -r '
    .[][] |
    "Username: \(.login)\nEffective Role: \(.role_name // "Not provided")\n"
'
echo
echo "=================================="
echo "     COLLABORATOR AUDIT COMPLETED"
echo "=================================="
