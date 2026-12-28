# Fix Tomcat Wrong Shutdown Port (accounts)

Production incident on **`accounts`**: `/opt/tomcat-fix-accounts/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
