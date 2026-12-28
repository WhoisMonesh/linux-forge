```bash
grep -n 'LEGACY_DRIFT_C075' /opt/k8s/serviceaccount-ci-bot.yaml
sed -i 's|LEGACY_DRIFT_C075|kind: ServiceAccount|g' /opt/k8s/serviceaccount-ci-bot.yaml
cat /opt/k8s/serviceaccount-ci-bot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/serviceaccount-ci-bot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
