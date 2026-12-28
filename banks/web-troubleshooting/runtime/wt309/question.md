# Fix Tomcat Insufficient 64m Heap OOM (finance)

Production incident on **`finance`**: `/opt/tomcat-fix-finance/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
