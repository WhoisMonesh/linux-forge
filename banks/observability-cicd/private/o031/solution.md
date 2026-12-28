```bash
grep -n 'LEGACY_DRIFT_O031' /opt/logging/docker-stdout.yml
sed -i 's|LEGACY_DRIFT_O031|name: docker-stdout|g' /opt/logging/docker-stdout.yml
cat /opt/logging/docker-stdout.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/docker-stdout.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
