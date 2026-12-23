#!/bin/bash

# Load common configuration
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

echo
show_repository

echo
echo "=================================="
echo "      GITHUB ACCESS MANAGEMENT"
echo "=================================="

# Verify repository access
check_repository

# Retrieve repository owner type
OWNER_TYPE=$(github_api_get \
    "repos/$REPO_OWNER/$REPO_NAME" \
    --jq '.owner.type')

# Get currently authenticated GitHub user
CURRENT_USER=$(gh api user --jq '.login')

echo
echo "Choose an operation:"
echo "1. Add Collaborator"
echo "2. Remove Collaborator"

read -r -p "Enter your choice: " choice

case "$choice" in

    1)

        echo
        echo "=================================="
        echo "         ADD COLLABORATOR"
        echo "=================================="

        read -r -p "Enter GitHub username: " username

        if ! validate_username "$username"; then
            exit 1
        fi

        # Check whether the user already has repository access
        if EXISTING_ACCESS=$(github_api_get \
            "repos/$REPO_OWNER/$REPO_NAME/collaborators/$username/permission" \
            2>/dev/null); then

            echo
            echo "This user already has repository access."
            echo "$EXISTING_ACCESS" |
                jq -r '"Current role: \(.role_name // .permission)"'

            echo
            echo "The requested operation may change existing access."

        else

            echo
            echo "No existing effective access was returned."
            echo "GitHub will verify the account and invitation."

        fi

        echo
        echo "Available permissions:"

        if [[ "$OWNER_TYPE" == "Organization" ]]; then

            echo "1. Read"
            echo "2. Write"
            echo "3. Maintain"
            echo "4. Admin"

            read -r -p "Select permission: " permission_choice

            case "$permission_choice" in

                1) permission="pull" ;;
                2) permission="push" ;;
                3) permission="maintain" ;;
                4) permission="admin" ;;

                *)
                    echo "Invalid permission selection."
                    exit 1
                    ;;

            esac

        else

            echo "This is a personal-account repository."
            echo "The configurable permission parameter is"
            echo "only supported for organization-owned repositories."
            echo "The API default is write access."

            permission="push"

        fi

        echo
        echo "Review the requested operation:"
        echo "Username: $username"
        echo "Repository: $REPO_OWNER/$REPO_NAME"
        echo "Permission: $permission"

        if [[ "$permission" == "admin" ]]; then

            echo
            echo "WARNING: You are granting administrator access."

        fi

        echo
        read -r -p "Type ADD to confirm: " confirmation

        if [[ "$confirmation" != "ADD" ]]; then

            echo "Operation cancelled."

            write_audit_log \
                "ADD" "$username" "$permission" "CANCELLED"

            exit 0

        fi

        echo
        echo "Sending collaborator request..."

        if gh api \
            --method PUT \
            --header "X-GitHub-Api-Version: $API_VERSION" \
            "repos/$REPO_OWNER/$REPO_NAME/collaborators/$username" \
            -f permission="$permission" \
            >/dev/null; then

            echo
            echo "GitHub accepted the collaborator request."
            echo "Check whether an invitation needs to be accepted."

            write_audit_log \
                "ADD" "$username" "$permission" "SUCCESS"

        else

            echo
            echo "ERROR: GitHub rejected the collaborator request."

            write_audit_log \
                "ADD" "$username" "$permission" "FAILED"

            exit 1

        fi

        ;;

    2)

        echo
        echo "=================================="
        echo "        REMOVE COLLABORATOR"
        echo "=================================="

        read -r -p "Enter GitHub username: " username

        if ! validate_username "$username"; then
            exit 1
        fi

        # Prevent accidental self-removal
        if [[ "${username,,}" == "${CURRENT_USER,,}" ]]; then

            echo "Error: Self-removal is blocked."
            echo "Use another authorized administrator."

            write_audit_log \
                "REMOVE" "$username" "N/A" "BLOCKED_SELF_REMOVAL"

            exit 1

        fi

        # Check whether the user has effective repository access
        if ! EXISTING_ACCESS=$(github_api_get \
            "repos/$REPO_OWNER/$REPO_NAME/collaborators/$username/permission" \
            2>/dev/null); then

            echo "Error: GitHub did not confirm this user's access."
            echo "No removal request will be sent."

            write_audit_log \
                "REMOVE" "$username" "N/A" "NOT_CONFIRMED"

            exit 1

        fi

        CURRENT_PERMISSION=$(echo "$EXISTING_ACCESS" |
            jq -r '.role_name // .permission // "unknown"')

        echo
        echo "User: $username"
        echo "Repository: $REPO_OWNER/$REPO_NAME"
        echo "Effective permission: $CURRENT_PERMISSION"

        echo
        echo "IMPORTANT:"
        echo "GitHub may include access inherited through teams,"
        echo "organization defaults or other permission sources."
        echo "This operation removes direct collaborator access."
        echo "Inherited access may remain."

        echo
        echo "WARNING: This is an access-changing operation."

        read -r -p "Type REMOVE $username to confirm: " confirmation

        if [[ "$confirmation" != "REMOVE $username" ]]; then

            echo "Operation cancelled."

            write_audit_log \
                "REMOVE" "$username" "$CURRENT_PERMISSION" "CANCELLED"

            exit 0

        fi

        echo
        echo "Removing direct collaborator access..."

        if gh api \
            --method DELETE \
            --header "X-GitHub-Api-Version: $API_VERSION" \
            "repos/$REPO_OWNER/$REPO_NAME/collaborators/$username" \
            >/dev/null; then

            echo
            echo "GitHub accepted the removal request."

            write_audit_log \
                "REMOVE" "$username" "$CURRENT_PERMISSION" "SUCCESS"

        else

            echo
            echo "ERROR: GitHub rejected the removal request."

            write_audit_log \
                "REMOVE" "$username" "$CURRENT_PERMISSION" "FAILED"

            exit 1

        fi

        ;;

    *)

        echo "Invalid option."
        exit 1

        ;;

esac

echo
echo "=================================="
echo "    ACCESS MANAGEMENT COMPLETED"
echo "=================================="
