```bash
grep -n 'LEGACY_DRIFT_C033' /opt/compose/vault-consul/docker-compose.yml
sed -i 's|LEGACY_DRIFT_C033|vault-consul:|g' /opt/compose/vault-consul/docker-compose.yml
cat /opt/compose/vault-consul/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/vault-consul/docker-compose.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C033`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
