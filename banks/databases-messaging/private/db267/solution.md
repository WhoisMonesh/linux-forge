```bash
grep -n 'LEGACY_DRIFT_DB267' /etc/elasticsearch/conf.d/config.yml
sed -i 's|LEGACY_DRIFT_DB267|network.host: 127.0.0.1|g' /etc/elasticsearch/conf.d/config.yml
cat /etc/elasticsearch/conf.d/config.yml
```

**Root cause & fix:** The pre-staged file `/etc/elasticsearch/conf.d/config.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
