# Fix Tomcat Insufficient 64m Heap OOM (crm)

Production incident on **`crm`**: `/opt/tomcat-fix-crm/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
