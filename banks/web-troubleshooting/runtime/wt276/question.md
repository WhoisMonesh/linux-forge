# Fix Tomcat Invalid Connector Port (graphql)

Tomcat for `graphql` fails to bind because `/opt/tomcat-fix-graphql/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
