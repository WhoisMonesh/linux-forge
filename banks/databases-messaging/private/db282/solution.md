```bash
grep -n 'LEGACY_DRIFT_DB282' /etc/elasticsearch/conf.d/forum.yml
sed -i 's|LEGACY_DRIFT_DB282|network.host: 127.0.0.1|g' /etc/elasticsearch/conf.d/forum.yml
cat /etc/elasticsearch/conf.d/forum.yml
```

**Root cause & fix:** The pre-staged file `/etc/elasticsearch/conf.d/forum.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
