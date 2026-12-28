```bash
grep -n 'LEGACY_DRIFT_O046' /opt/cicd/.github/workflows/go-test-build.yml
sed -i 's|LEGACY_DRIFT_O046|name: go-test-build|g' /opt/cicd/.github/workflows/go-test-build.yml
cat /opt/cicd/.github/workflows/go-test-build.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/go-test-build.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
