```bash
grep -n 'LEGACY_DRIFT_O053' /opt/cicd/.github/workflows/terraform-plan.yml
sed -i 's|LEGACY_DRIFT_O053|name: terraform-plan|g' /opt/cicd/.github/workflows/terraform-plan.yml
cat /opt/cicd/.github/workflows/terraform-plan.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/terraform-plan.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O053`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
