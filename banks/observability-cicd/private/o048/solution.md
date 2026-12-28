```bash
grep -n 'LEGACY_DRIFT_O048' /opt/cicd/.github/workflows/python-pytest.yml
sed -i 's|LEGACY_DRIFT_O048|name: python-pytest|g' /opt/cicd/.github/workflows/python-pytest.yml
cat /opt/cicd/.github/workflows/python-pytest.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/python-pytest.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
