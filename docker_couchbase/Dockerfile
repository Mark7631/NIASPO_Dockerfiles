FROM couchbase:community

COPY init-couchbase.sh /init-couchbase.sh
RUN chmod +x /init-couchbase.sh

EXPOSE 8091

ENTRYPOINT ["/init-couchbase.sh"]
