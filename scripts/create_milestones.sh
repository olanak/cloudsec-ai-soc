#!/usr/bin/env bash

# This script creates milestones for a GitHub repository using the GitHub API.

set -euo pipefail
REPO="olanak/cloudsec-ai-soc"

MILESTONES=(
    "v0.1 - Platform Foundation and Plugin Management"
    "v0.2 - Simulation, Replay and Detection Engine"
    "v0.3 - Azure Integration and Investigation"
    "v0.4 - AI-Assisted Investigation and RAG"
    "v0.5 - Multi-Cloud Provider Integration"
    "v0.6 - Policy-Controlled Remediation"
    "v0.7 - Compliance Extensibility and Verification"
    "v1.0 - Portfolio Release and Evaluation"
)

APPLY=false

case "$#" in
    0)
        ;;
    1)
        if [[ "$1" == "--apply" ]]; then
            APPLY=true
        else
            echo "Usage: $0 [--apply]" >&2
            exit 1
        fi
        ;;
    *)
        echo "Usage: $0 [--apply]" >&2
        exit 1
        ;;
esac

echo "Target repository: $REPO"
echo "Retrieving existing milestones..."

EXISTING_MILESTONES=$(gh api \
    "repos/$REPO/milestones?state=all" \
    --paginate \
    --jq '.[].title')

echo ""

for milestone in "${MILESTONES[@]}"; do

    if grep -Fxq -- "$milestone" <<< "$EXISTING_MILESTONES"; then
        echo "[SKIP] $milestone"
        continue
    else
        status=$?

        if [[ "$status" -ne 1 ]]; then
            echo "[ERROR] Milestone lookup failed" >&2
            exit 1
        fi
    fi

    if [[ "$APPLY" == "true" ]]; then

        gh api \
            --method POST \
            "repos/$REPO/milestones" \
            -f title="$milestone" \
            -f state="open" \
            --silent

        echo "[CREATED] $milestone"

    else
        echo "[CREATE - DRY RUN] $milestone"
    fi

done

echo ""

if [[ "$APPLY" == "true" ]]; then
    echo "Milestone creation completed."
else
    echo "Dry run completed. Use --apply to create milestones."
fi
