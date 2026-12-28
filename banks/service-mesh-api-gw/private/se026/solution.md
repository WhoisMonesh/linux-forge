```bash
grep -n 'legacy-se026.invalid' /opt/mesh/istio/vs-cron.yaml
sed -i 's|legacy-se026.invalid|cron.svc.cluster.local|g' /opt/mesh/istio/vs-cron.yaml
cat /opt/mesh/istio/vs-cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-cron.yaml` contained a drifted/misconfigured value (`legacy-se026.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
