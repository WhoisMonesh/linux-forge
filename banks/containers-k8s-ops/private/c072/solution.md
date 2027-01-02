```bash
grep -n 'probes_unconfigured' /opt/k8s/cronjob-nightly-bkp.yaml
sed -i 's|probes_unconfigured|kind: CronJob|g' /opt/k8s/cronjob-nightly-bkp.yaml
cat /opt/k8s/cronjob-nightly-bkp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/cronjob-nightly-bkp.yaml` contained a drifted/misconfigured value (`probes_unconfigured`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
