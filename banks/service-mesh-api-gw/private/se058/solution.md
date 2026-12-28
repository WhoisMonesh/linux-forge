```bash
grep -n 'legacy-se058.invalid' /opt/mesh/istio/vs-log.yaml
sed -i 's|legacy-se058.invalid|log.svc.cluster.local|g' /opt/mesh/istio/vs-log.yaml
cat /opt/mesh/istio/vs-log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-log.yaml` contained a drifted/misconfigured value (`legacy-se058.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
