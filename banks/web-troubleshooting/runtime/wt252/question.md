# Fix Tomcat Wrong Shutdown Port (catalog)

Production incident on **`catalog`**: `/opt/tomcat-fix-catalog/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
