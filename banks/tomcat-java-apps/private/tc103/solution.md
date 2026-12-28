```bash
grep -n 'LEGACY_DRIFT_TC103' /opt/tomcat-inventory/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC103|-Xmx1024m|g' /opt/tomcat-inventory/bin/setenv.sh
chmod +x /opt/tomcat-inventory/bin/setenv.sh
ls -l /opt/tomcat-inventory/bin/setenv.sh && head -n 25 /opt/tomcat-inventory/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-inventory/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
