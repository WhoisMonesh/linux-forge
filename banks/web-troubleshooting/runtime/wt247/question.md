# Fix Tomcat Wrong Shutdown Port (auth)

Production incident on **`auth`**: `/opt/tomcat-fix-auth/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
