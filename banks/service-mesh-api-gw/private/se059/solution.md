```bash
grep -n 'legacy-se059.invalid' /opt/mesh/istio/vs-mail.yaml
sed -i 's|legacy-se059.invalid|mail.svc.cluster.local|g' /opt/mesh/istio/vs-mail.yaml
cat /opt/mesh/istio/vs-mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-mail.yaml` contained a drifted/misconfigured value (`legacy-se059.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
