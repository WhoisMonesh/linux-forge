Inspect `/opt/tomcat-grpc/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/grpcDS"` without deleting the rest of the file.
