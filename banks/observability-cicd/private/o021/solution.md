```bash
grep -n 'alert: UnconfiguredServiceAlert_o021' /opt/prometheus/alerts/CronJobMissed.yml
sed -i 's|alert: UnconfiguredServiceAlert_o021|alert: CronJobMissed|g' /opt/prometheus/alerts/CronJobMissed.yml
promtool check config /opt/prometheus/alerts/CronJobMissed.yml
cat /opt/prometheus/alerts/CronJobMissed.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/CronJobMissed.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
