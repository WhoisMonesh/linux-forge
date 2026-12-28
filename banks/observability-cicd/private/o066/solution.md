```bash
grep -n 'LEGACY_DRIFT_O066' /opt/cicd/.github/workflows/tag-semver.yml
sed -i 's|LEGACY_DRIFT_O066|name: tag-semver|g' /opt/cicd/.github/workflows/tag-semver.yml
cat /opt/cicd/.github/workflows/tag-semver.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/tag-semver.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
