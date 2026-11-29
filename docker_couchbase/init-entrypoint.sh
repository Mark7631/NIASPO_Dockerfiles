#!/bin/bash

/entrypoint.sh couchbase-server &
PID=$!

echo "Ожидание запуска Couchbase Server..."
until curl -s http://127.0.0 > /dev/null; do
    sleep 2
done

curl -s -X POST http://127.0.0/default \
    -d memoryQuota=256 \
    -d indexMemoryQuota=256

curl -s -X POST http://127.0.0 \
    -d services=kv

curl -s -X POST http://127.0.0 \
    -d port=8091 \
    -d username=admin \
    -d password=password123

curl -s -u admin:password123 -X POST http://127.0.0/default/buckets \
    -d name=demo_bucket \
    -d bucketType=couchbase \
    -d ramQuota=100

sleep 3

curl -s -u admin:password123 -X POST http://127.0.0/default/buckets/demo_bucket/docs/user_1 \
    -d 'value={"name":"Иван Иванов","role":"Студент","project":"docker_couchbase","status":"active"}'

echo "запущен"

wait $PID
