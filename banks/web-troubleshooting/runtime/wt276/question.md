# Fix Tomcat Wrong Shutdown Port (graphql)

Production incident on **`graphql`**: `/opt/tomcat-fix-graphql/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
