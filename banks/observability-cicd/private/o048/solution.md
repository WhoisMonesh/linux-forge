```bash
grep -n 'deprecated_alert_val' /opt/cicd/.github/workflows/python-pytest.yml
sed -i 's|deprecated_alert_val|name: python-pytest|g' /opt/cicd/.github/workflows/python-pytest.yml
cat /opt/cicd/.github/workflows/python-pytest.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/python-pytest.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
