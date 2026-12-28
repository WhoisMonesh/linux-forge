```bash
grep -n 'LEGACY_PROBE_CMD_sc027' /opt/scripts/healthcheck/flare.sh
sed -i 's|LEGACY_PROBE_CMD_sc027|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/flare.sh
chmod +x /opt/scripts/healthcheck/flare.sh
ls -l /opt/scripts/healthcheck/flare.sh && head -n 25 /opt/scripts/healthcheck/flare.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/flare.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
