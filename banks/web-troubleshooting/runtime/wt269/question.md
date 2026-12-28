# Fix Tomcat Invalid Connector Port (finance)

Tomcat for `finance` fails to bind because `/opt/tomcat-fix-finance/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
