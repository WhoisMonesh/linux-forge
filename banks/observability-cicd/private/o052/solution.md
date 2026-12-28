```bash
grep -n 'LEGACY_DRIFT_O052' /opt/cicd/.github/workflows/trivy-scan.yml
sed -i 's|LEGACY_DRIFT_O052|name: trivy-scan|g' /opt/cicd/.github/workflows/trivy-scan.yml
cat /opt/cicd/.github/workflows/trivy-scan.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/trivy-scan.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O052`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
