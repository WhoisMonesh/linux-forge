```bash
grep -n 'LEGACY_DRIFT_O065' /opt/cicd/.github/workflows/db-migration.yml
sed -i 's|LEGACY_DRIFT_O065|name: db-migration|g' /opt/cicd/.github/workflows/db-migration.yml
cat /opt/cicd/.github/workflows/db-migration.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/db-migration.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
