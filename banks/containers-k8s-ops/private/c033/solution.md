```bash
grep -n 'probes_unconfigured' /opt/compose/vault-consul/docker-compose.yml
sed -i 's|probes_unconfigured|vault-consul:|g' /opt/compose/vault-consul/docker-compose.yml
cat /opt/compose/vault-consul/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/vault-consul/docker-compose.yml` contained a drifted/misconfigured value (`probes_unconfigured`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
