```bash
grep -n 'LEGACY_DRIFT_O056' /opt/cicd/.github/workflows/helm-release.yml
sed -i 's|LEGACY_DRIFT_O056|name: helm-release|g' /opt/cicd/.github/workflows/helm-release.yml
cat /opt/cicd/.github/workflows/helm-release.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/helm-release.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
