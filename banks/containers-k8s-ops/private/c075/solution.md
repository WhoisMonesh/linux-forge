```bash
grep -n 'probes_unconfigured' /opt/k8s/serviceaccount-ci-bot.yaml
sed -i 's|probes_unconfigured|kind: ServiceAccount|g' /opt/k8s/serviceaccount-ci-bot.yaml
cat /opt/k8s/serviceaccount-ci-bot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/serviceaccount-ci-bot.yaml` contained a drifted/misconfigured value (`probes_unconfigured`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
