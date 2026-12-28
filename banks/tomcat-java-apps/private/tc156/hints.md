Inspect `/opt/tomcat-graphql/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/graphqlDS"` without deleting the rest of the file.
