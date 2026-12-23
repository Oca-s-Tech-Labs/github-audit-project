#!/bin/bash

# Load common configuration
source "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"

echo
show_repository

echo
echo "=================================="
echo "       GITHUB SECURITY AUDIT"
echo "=================================="

# Verify repository access
check_repository

echo
echo "Checking repository security settings..."
echo

# Retrieve repository information
REPO_DATA=$(github_api_get "repos/$REPO_OWNER/$REPO_NAME")

# Check Dependabot vulnerability alerts
ALERT_STATUS=$(github_api_status \
    "repos/$REPO_OWNER/$REPO_NAME/vulnerability-alerts")

display_feature_status \
    "Dependabot Vulnerability Alerts" \
    "$ALERT_STATUS"

# Check Dependabot security updates
SECURITY_UPDATES_STATUS=$(github_api_status \
    "repos/$REPO_OWNER/$REPO_NAME/automated-security-fixes")

display_feature_status \
    "Dependabot Security Updates" \
    "$SECURITY_UPDATES_STATUS"

# Check secret scanning
SECRET_SCANNING=$(echo "$REPO_DATA" |
    jq -r '
        if .security_and_analysis.secret_scanning.status == "enabled"
        then "ENABLED"
        elif .security_and_analysis.secret_scanning.status == "disabled"
        then "DISABLED"
        else "UNKNOWN (NOT RETURNED)"
        end
    ')

echo "Secret Scanning: $SECRET_SCANNING"

# Check secret scanning push protection
PUSH_PROTECTION=$(echo "$REPO_DATA" |
    jq -r '
        if .security_and_analysis.secret_scanning_push_protection.status == "enabled"
        then "ENABLED"
        elif .security_and_analysis.secret_scanning_push_protection.status == "disabled"
        then "DISABLED"
        else "UNKNOWN (NOT RETURNED)"
        end
    ')

echo "Secret Scanning Push Protection: $PUSH_PROTECTION"

# Check GitHub Advanced Security
ADVANCED_SECURITY=$(echo "$REPO_DATA" |
    jq -r '
        if .security_and_analysis.advanced_security.status == "enabled"
        then "ENABLED"
        elif .security_and_analysis.advanced_security.status == "disabled"
        then "DISABLED"
        else "UNKNOWN (NOT RETURNED)"
        end
    ')

echo "GitHub Advanced Security: $ADVANCED_SECURITY"

# Check private vulnerability reporting
if PRIVATE_REPORTING_DATA=$(github_api_get \
    "repos/$REPO_OWNER/$REPO_NAME/private-vulnerability-reporting" \
    2>/dev/null); then

    PRIVATE_REPORTING=$(echo "$PRIVATE_REPORTING_DATA" |
        jq -r '
            if .enabled == true then "ENABLED"
            elif .enabled == false then "DISABLED"
            else "UNKNOWN"
            end
        ')

else

    PRIVATE_REPORTING="UNKNOWN (REQUEST FAILED)"

fi

echo "Private Vulnerability Reporting: $PRIVATE_REPORTING"

echo
echo "=================================="
echo "      SECURITY AUDIT COMPLETED"
echo "=================================="
