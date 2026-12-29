```bash
grep -n 'deprecated_k8s_val' /opt/k8s/serviceaccount-ci-bot.yaml
sed -i 's|deprecated_k8s_val|kind: ServiceAccount|g' /opt/k8s/serviceaccount-ci-bot.yaml
cat /opt/k8s/serviceaccount-ci-bot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/serviceaccount-ci-bot.yaml` contained a drifted/misconfigured value (`deprecated_k8s_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
