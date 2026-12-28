# Fix Tomcat Wrong Shutdown Port (identity)

Production incident on **`identity`**: `/opt/tomcat-fix-identity/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
