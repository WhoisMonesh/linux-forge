```bash
grep -n 'probes_unconfigured' /opt/compose/loki-promtail/docker-compose.yml
sed -i 's|probes_unconfigured|loki-promtail:|g' /opt/compose/loki-promtail/docker-compose.yml
cat /opt/compose/loki-promtail/docker-compose.yml
```

**Root cause & fix:** The pre-staged file `/opt/compose/loki-promtail/docker-compose.yml` contained a drifted/misconfigured value (`probes_unconfigured`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
