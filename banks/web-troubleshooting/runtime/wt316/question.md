# Fix Tomcat Insufficient 64m Heap OOM (graphql)

Production incident on **`graphql`**: `/opt/tomcat-fix-graphql/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
