```bash
grep -n 'probes_unconfigured' /opt/compose/rabbit-mgmt/docker-compose.yml
sed -i 's|probes_unconfigured|rabbit-mgmt:|g' /opt/compose/rabbit-mgmt/docker-compose.yml
cat /opt/compose/rabbit-mgmt/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/rabbit-mgmt/docker-compose.yml` contained a drifted/misconfigured value (`probes_unconfigured`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
