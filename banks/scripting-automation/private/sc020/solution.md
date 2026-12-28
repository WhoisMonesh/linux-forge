```bash
grep -n 'LEGACY_PROBE_CMD_sc020' /opt/scripts/healthcheck/crown.sh
sed -i 's|LEGACY_PROBE_CMD_sc020|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/crown.sh
chmod +x /opt/scripts/healthcheck/crown.sh
ls -l /opt/scripts/healthcheck/crown.sh && head -n 25 /opt/scripts/healthcheck/crown.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/crown.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
