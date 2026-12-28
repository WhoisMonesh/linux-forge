```bash
grep -n 'LEGACY_DRIFT_SC222' /opt/scripts/audit/lattice.sh
sed -i 's|LEGACY_DRIFT_SC222|stat /etc/shadow|g' /opt/scripts/audit/lattice.sh
chmod +x /opt/scripts/audit/lattice.sh
ls -l /opt/scripts/audit/lattice.sh && head -n 25 /opt/scripts/audit/lattice.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/audit/lattice.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_SC222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
