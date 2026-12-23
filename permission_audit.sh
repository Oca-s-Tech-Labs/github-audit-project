#!/bin/bash

# Load common configuration
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

echo
show_repository

echo
echo "=================================="
echo "        PERMISSION AUDIT"
echo "=================================="

# Verify repository access
check_repository

echo
echo "Retrieving user permissions..."
echo

# Retrieve all collaborator pages
github_api_get \
    "repos/$REPO_OWNER/$REPO_NAME/collaborators?per_page=100" \
    --paginate |
jq -s -r '
    .[][] |

    (
        .role_name //
        (
            if .permissions.admin then "admin"
            elif .permissions.maintain then "maintain"
            elif .permissions.push then "write"
            elif .permissions.triage then "triage"
            elif .permissions.pull then "read"
            else "unknown"
            end
        )
    ) as $effective_role |

    [
        .login,
        $effective_role,
        (.permissions // {} |
            if .admin then "admin"
            elif .push then "write"
            elif .pull then "read"
            else "unknown"
            end
        )
    ] |

    @tsv
' |
while IFS=$'\t' read -r username effective_role base_permission; do

    echo "Username: $username"
    echo "Effective Role: $effective_role"
    echo "Base Permission: $base_permission"
    echo "----------------------------------"

done

echo
echo "=================================="
echo "      PERMISSION AUDIT COMPLETED"
echo "=================================="
