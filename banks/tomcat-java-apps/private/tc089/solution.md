```bash
grep -n 'LEGACY_DRIFT_TC089' /opt/tomcat-finance/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC089|-Xmx1536m|g' /opt/tomcat-finance/bin/setenv.sh
chmod +x /opt/tomcat-finance/bin/setenv.sh
ls -l /opt/tomcat-finance/bin/setenv.sh && head -n 25 /opt/tomcat-finance/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-finance/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
