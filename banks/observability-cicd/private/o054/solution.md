```bash
grep -n 'LEGACY_DRIFT_O054' /opt/cicd/.github/workflows/terraform-apply.yml
sed -i 's|LEGACY_DRIFT_O054|name: terraform-apply|g' /opt/cicd/.github/workflows/terraform-apply.yml
cat /opt/cicd/.github/workflows/terraform-apply.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/terraform-apply.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
