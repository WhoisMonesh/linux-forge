```bash
grep -n 'LEGACY_DRIFT_C045' /opt/compose/rabbit-mgmt/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C045|rabbit-mgmt:|g' /opt/compose/rabbit-mgmt/docker-compose.yml
cat /opt/compose/rabbit-mgmt/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/rabbit-mgmt/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C045`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
