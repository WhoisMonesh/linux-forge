```bash
grep -n 'LEGACY_PROBE_CMD_sc038' /opt/scripts/healthcheck/jet.sh
sed -i 's|LEGACY_PROBE_CMD_sc038|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/jet.sh
chmod +x /opt/scripts/healthcheck/jet.sh
ls -l /opt/scripts/healthcheck/jet.sh && head -n 25 /opt/scripts/healthcheck/jet.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/jet.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
