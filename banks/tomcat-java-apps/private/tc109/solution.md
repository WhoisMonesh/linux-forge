```bash
grep -n 'LEGACY_DRIFT_TC109' /opt/tomcat-links/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC109|-Xmx512m|g' /opt/tomcat-links/bin/setenv.sh
chmod +x /opt/tomcat-links/bin/setenv.sh
ls -l /opt/tomcat-links/bin/setenv.sh && head -n 25 /opt/tomcat-links/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-links/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC109`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
