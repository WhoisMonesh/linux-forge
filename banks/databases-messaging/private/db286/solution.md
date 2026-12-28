```bash
grep -n 'LEGACY_DRIFT_DB286' /etc/elasticsearch/conf.d/graphql.yml
sed -i 's|LEGACY_DRIFT_DB286|network.host: 127.0.0.1|g' /etc/elasticsearch/conf.d/graphql.yml
cat /etc/elasticsearch/conf.d/graphql.yml
```

**Root cause & fix:** The pre-staged file `/etc/elasticsearch/conf.d/graphql.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
