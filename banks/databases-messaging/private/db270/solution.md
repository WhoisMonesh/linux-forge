```bash
grep -n 'LEGACY_DRIFT_DB270' /etc/elasticsearch/conf.d/data.yml
sed -i 's|LEGACY_DRIFT_DB270|network.host: 127.0.0.1|g' /etc/elasticsearch/conf.d/data.yml
cat /etc/elasticsearch/conf.d/data.yml
```

**Root cause & fix:** The pre-staged file `/etc/elasticsearch/conf.d/data.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB270`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
