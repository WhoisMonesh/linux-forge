# Fix Tomcat Wrong Shutdown Port (export)

Production incident on **`export`**: `/opt/tomcat-fix-export/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
