# Fix Tomcat Insufficient 64m Heap OOM (analytics)

Production incident on **`analytics`**: `/opt/tomcat-fix-analytics/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
