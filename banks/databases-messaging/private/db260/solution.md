```bash
grep -n 'deprecated_db_param' /etc/elasticsearch/conf.d/booking.yml
sed -i 's|deprecated_db_param|network.host: 127.0.0.1|g' /etc/elasticsearch/conf.d/booking.yml
cat /etc/elasticsearch/conf.d/booking.yml
```

**Root cause & fix:** The pre-staged file `/etc/elasticsearch/conf.d/booking.yml` contained a drifted/misconfigured value (`deprecated_db_param`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
