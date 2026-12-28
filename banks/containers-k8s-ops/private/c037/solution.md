```bash
grep -n 'LEGACY_DRIFT_C037' /opt/compose/jenkins-agent/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C037|jenkins-agent:|g' /opt/compose/jenkins-agent/docker-compose.yml
cat /opt/compose/jenkins-agent/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/jenkins-agent/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
