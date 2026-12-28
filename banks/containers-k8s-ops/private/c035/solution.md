```bash
grep -n 'LEGACY_DRIFT_C035' /opt/compose/gitlab-runner/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C035|gitlab-runner:|g' /opt/compose/gitlab-runner/docker-compose.yml
cat /opt/compose/gitlab-runner/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/gitlab-runner/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
