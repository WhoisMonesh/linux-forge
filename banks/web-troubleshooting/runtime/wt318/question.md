# Fix Tomcat Insufficient 64m Heap OOM (helpdesk)

Production incident on **`helpdesk`**: `/opt/tomcat-fix-helpdesk/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
