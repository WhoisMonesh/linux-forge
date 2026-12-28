```bash
grep -n 'legacy-se001.invalid' /opt/mesh/istio/vs-acct.yaml
sed -i 's|legacy-se001.invalid|acct.svc.cluster.local|g' /opt/mesh/istio/vs-acct.yaml
cat /opt/mesh/istio/vs-acct.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-acct.yaml` contained a drifted/misconfigured value (`legacy-se001.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
