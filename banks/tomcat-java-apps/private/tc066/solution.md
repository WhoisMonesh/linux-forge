```bash
grep -n 'LEGACY_DRIFT_TC066' /opt/tomcat-audit/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC066|-Xmx1792m|g' /opt/tomcat-audit/bin/setenv.sh
chmod +x /opt/tomcat-audit/bin/setenv.sh
ls -l /opt/tomcat-audit/bin/setenv.sh && head -n 25 /opt/tomcat-audit/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-audit/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
