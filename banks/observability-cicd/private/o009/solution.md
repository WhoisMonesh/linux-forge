```bash
grep -n 'alert: LegacyPlaceholder_o009' /opt/prometheus/alerts/PostgresDown.yml
sed -i 's|alert: LegacyPlaceholder_o009|alert: PostgresDown|g' /opt/prometheus/alerts/PostgresDown.yml
promtool check config /opt/prometheus/alerts/PostgresDown.yml
cat /opt/prometheus/alerts/PostgresDown.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/PostgresDown.yml` contained a drifted/misconfigured value (`alert: LegacyPlaceholder_o009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
