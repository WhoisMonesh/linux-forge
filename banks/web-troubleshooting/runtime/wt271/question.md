# Fix Tomcat Wrong Shutdown Port (forms)

Production incident on **`forms`**: `/opt/tomcat-fix-forms/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
