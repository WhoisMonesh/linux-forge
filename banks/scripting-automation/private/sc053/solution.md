```bash
grep -n 'LEGACY_PROBE_CMD_sc053' /opt/scripts/healthcheck/node.sh
sed -i 's|LEGACY_PROBE_CMD_sc053|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/node.sh
chmod +x /opt/scripts/healthcheck/node.sh
ls -l /opt/scripts/healthcheck/node.sh && head -n 25 /opt/scripts/healthcheck/node.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/node.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc053`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
