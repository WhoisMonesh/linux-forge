```bash
grep -n 'alert: UnconfiguredServiceAlert_o015' /opt/prometheus/alerts/KafkaConsumerLag.yml
sed -i 's|alert: UnconfiguredServiceAlert_o015|alert: KafkaConsumerLag|g' /opt/prometheus/alerts/KafkaConsumerLag.yml
promtool check config /opt/prometheus/alerts/KafkaConsumerLag.yml
cat /opt/prometheus/alerts/KafkaConsumerLag.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/KafkaConsumerLag.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
