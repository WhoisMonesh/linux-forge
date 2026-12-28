```bash
grep -n 'legacy-se038.invalid' /opt/mesh/istio/vs-flag.yaml
sed -i 's|legacy-se038.invalid|flag.svc.cluster.local|g' /opt/mesh/istio/vs-flag.yaml
cat /opt/mesh/istio/vs-flag.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-flag.yaml` contained a drifted/misconfigured value (`legacy-se038.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
