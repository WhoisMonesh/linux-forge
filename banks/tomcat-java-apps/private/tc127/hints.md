Inspect `/opt/tomcat-auth/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/authDS"` without deleting the rest of the file.
