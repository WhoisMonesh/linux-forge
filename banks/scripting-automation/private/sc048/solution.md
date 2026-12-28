```bash
grep -n 'LEGACY_PROBE_CMD_sc048' /opt/scripts/healthcheck/mercury.sh
sed -i 's|LEGACY_PROBE_CMD_sc048|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/mercury.sh
chmod +x /opt/scripts/healthcheck/mercury.sh
ls -l /opt/scripts/healthcheck/mercury.sh && head -n 25 /opt/scripts/healthcheck/mercury.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/mercury.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
