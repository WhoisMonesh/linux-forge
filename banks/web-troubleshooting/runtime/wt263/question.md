# Fix Tomcat Wrong Shutdown Port (email)

Production incident on **`email`**: `/opt/tomcat-fix-email/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
