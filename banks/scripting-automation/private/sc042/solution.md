```bash
grep -n 'LEGACY_PROBE_CMD_sc042' /opt/scripts/healthcheck/lattice.sh
sed -i 's|LEGACY_PROBE_CMD_sc042|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/lattice.sh
chmod +x /opt/scripts/healthcheck/lattice.sh
ls -l /opt/scripts/healthcheck/lattice.sh && head -n 25 /opt/scripts/healthcheck/lattice.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/lattice.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
