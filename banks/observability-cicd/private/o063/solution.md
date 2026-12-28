```bash
grep -n 'LEGACY_DRIFT_O063' /opt/cicd/.github/workflows/canary-rollout.yml
sed -i 's|LEGACY_DRIFT_O063|name: canary-rollout|g' /opt/cicd/.github/workflows/canary-rollout.yml
cat /opt/cicd/.github/workflows/canary-rollout.yml
```

**Root cause & fix:** The pre-staged file `/opt/cicd/.github/workflows/canary-rollout.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
