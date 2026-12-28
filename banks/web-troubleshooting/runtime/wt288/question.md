# Fix Tomcat Insufficient 64m Heap OOM (billing)

Production incident on **`billing`**: `/opt/tomcat-fix-billing/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
