Inspect `/opt/tomcat-identity/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/identityDS"` without deleting the rest of the file.
