```bash
grep -n 'deprecated_alert_val' /opt/cicd/.github/workflows/secret-gitleaks.yml
sed -i 's|deprecated_alert_val|name: secret-gitleaks|g' /opt/cicd/.github/workflows/secret-gitleaks.yml
cat /opt/cicd/.github/workflows/secret-gitleaks.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/secret-gitleaks.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
