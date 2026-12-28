```bash
grep -n 'LEGACY_PROBE_CMD_sc040' /opt/scripts/healthcheck/kite.sh
sed -i 's|LEGACY_PROBE_CMD_sc040|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/kite.sh
chmod +x /opt/scripts/healthcheck/kite.sh
ls -l /opt/scripts/healthcheck/kite.sh && head -n 25 /opt/scripts/healthcheck/kite.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/kite.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
