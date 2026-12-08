# test 1
curl -i http://localhost:3000/

# test 2
curl -i -X POST http://localhost:3000/api/shorten \
    -H 'Content-Type: application/json' \
    -d '{"url":"https://example.com"}'

# test 3
curl -i -X POST http://localhost:3000/api/shorten \
    -H 'Content-Type: application/json' \
    -d '{"url":"https://example.com"}'

# test 4
curl -i http://localhost:3000/a3f291

# test 5
curl -i -X POST http://localhost:3000/api/shorten \
    -H 'Content-Type: application/json' \
    -d '{"url":"not-a-url"}'
