```bash
grep -n 'LEGACY_PROBE_CMD_sc059' /opt/scripts/healthcheck/oxide.sh
sed -i 's|LEGACY_PROBE_CMD_sc059|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/oxide.sh
chmod +x /opt/scripts/healthcheck/oxide.sh
ls -l /opt/scripts/healthcheck/oxide.sh && head -n 25 /opt/scripts/healthcheck/oxide.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/oxide.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
