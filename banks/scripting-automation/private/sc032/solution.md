```bash
grep -n 'LEGACY_PROBE_CMD_sc032' /opt/scripts/healthcheck/granite.sh
sed -i 's|LEGACY_PROBE_CMD_sc032|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/granite.sh
chmod +x /opt/scripts/healthcheck/granite.sh
ls -l /opt/scripts/healthcheck/granite.sh && head -n 25 /opt/scripts/healthcheck/granite.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/granite.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
