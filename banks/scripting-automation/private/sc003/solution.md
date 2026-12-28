```bash
grep -n 'LEGACY_PROBE_CMD_sc003' /opt/scripts/healthcheck/gamma.sh
sed -i 's|LEGACY_PROBE_CMD_sc003|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/gamma.sh
chmod +x /opt/scripts/healthcheck/gamma.sh
ls -l /opt/scripts/healthcheck/gamma.sh && head -n 25 /opt/scripts/healthcheck/gamma.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/gamma.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc003`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
