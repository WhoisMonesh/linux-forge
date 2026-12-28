```bash
grep -n 'LEGACY_DRIFT_C072' /opt/k8s/cronjob-nightly-bkp.yaml
sed -i 's|LEGACY_DRIFT_C072|kind: CronJob|g' /opt/k8s/cronjob-nightly-bkp.yaml
cat /opt/k8s/cronjob-nightly-bkp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/cronjob-nightly-bkp.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
