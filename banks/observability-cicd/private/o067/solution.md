```bash
grep -n 'LEGACY_DRIFT_O067' /opt/cicd/.github/workflows/changelog-gen.yml
sed -i 's|LEGACY_DRIFT_O067|name: changelog-gen|g' /opt/cicd/.github/workflows/changelog-gen.yml
cat /opt/cicd/.github/workflows/changelog-gen.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/changelog-gen.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
