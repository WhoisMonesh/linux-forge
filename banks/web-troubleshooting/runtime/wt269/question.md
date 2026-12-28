# Fix Tomcat Wrong Shutdown Port (finance)

Production incident on **`finance`**: `/opt/tomcat-fix-finance/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
