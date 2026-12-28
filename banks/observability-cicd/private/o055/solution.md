```bash
grep -n 'LEGACY_DRIFT_O055' /opt/cicd/.github/workflows/ansible-lint.yml
sed -i 's|LEGACY_DRIFT_O055|name: ansible-lint|g' /opt/cicd/.github/workflows/ansible-lint.yml
cat /opt/cicd/.github/workflows/ansible-lint.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/ansible-lint.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
