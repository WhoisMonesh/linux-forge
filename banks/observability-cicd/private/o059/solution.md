```bash
grep -n 'LEGACY_DRIFT_O059' /opt/cicd/.github/workflows/secret-gitleaks.yml
sed -i 's|LEGACY_DRIFT_O059|name: secret-gitleaks|g' /opt/cicd/.github/workflows/secret-gitleaks.yml
cat /opt/cicd/.github/workflows/secret-gitleaks.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/secret-gitleaks.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
