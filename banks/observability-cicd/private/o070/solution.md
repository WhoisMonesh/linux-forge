```bash
grep -n 'deprecated_alert_val' /opt/cicd/.github/workflows/pr-preview.yml
sed -i 's|deprecated_alert_val|name: pr-preview|g' /opt/cicd/.github/workflows/pr-preview.yml
cat /opt/cicd/.github/workflows/pr-preview.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/pr-preview.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
