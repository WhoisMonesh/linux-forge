```bash
grep -n 'LEGACY_DRIFT_O058' /opt/cicd/.github/workflows/sast-semgrep.yml
sed -i 's|LEGACY_DRIFT_O058|name: sast-semgrep|g' /opt/cicd/.github/workflows/sast-semgrep.yml
cat /opt/cicd/.github/workflows/sast-semgrep.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/sast-semgrep.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
