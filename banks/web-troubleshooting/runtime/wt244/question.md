# Fix Tomcat Wrong Shutdown Port (api)

Production incident on **`api`**: `/opt/tomcat-fix-api/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
