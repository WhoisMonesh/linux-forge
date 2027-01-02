```bash
grep -n 'alert: UnconfiguredServiceAlert_o020' /opt/prometheus/alerts/PodCrashLooping.yml
sed -i 's|alert: UnconfiguredServiceAlert_o020|alert: PodCrashLooping|g' /opt/prometheus/alerts/PodCrashLooping.yml
promtool check config /opt/prometheus/alerts/PodCrashLooping.yml
cat /opt/prometheus/alerts/PodCrashLooping.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/PodCrashLooping.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
