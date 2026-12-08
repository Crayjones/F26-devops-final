# This project is a url link shortener

## How to run

To build and run the docker container, you must run:

```shell
docker build -t url-shortener .

docker run -d --name url-shortener -p SOMEPORT:SOMEPORT url-shortener
```

## How to run over ansible

You run this over ansible using the deploy.yml playbook
Configure the inventory.ini to configure what ansible is hitting

```yaml
; the computer you want to run the service on (must run as root)
[server]
HOST
```

Make sure you have ssh key for the root user
You can then run ansible

```shell
ansible-playbook -i inventory.ini deploy.yml
```

## How to test

Once ran, you can check service on host (must be ran on host as the service binds to localhost)
running the commands:

### Test 1: Verify the Application Is Running
```bash
curl -i http://localhost:3000/
```
Expected result:
- An HTTP `200 OK` response.
- HTML containing the application's frontend.
### Test 2: Create a Shortened URL
```bash
curl -i -X POST http://localhost:3000/api/shorten \
-H 'Content-Type: application/json' \
-d '{"url":"https://example.com"}'
```
Example response body:
```json
{
    "originalUrl": "https://example.com/",
    "shortUrl": "http://localhost:3000/EXISTINGLINK",
    "existing": false
}
```
Expected result: HTTP `201 Created` when submitting a URL that has not been
shortened previously. Your generated identifier and base URL may differ from the
example.
### Test 3: Verify Duplicate Prevention
Execute the same request again:
```bash
curl -i -X POST http://localhost:3000/api/shorten \
-H 'Content-Type: application/json' \
-d '{"url":"https://example.com"}'
```
Expected result:
- HTTP `200 OK`.
- The same shortened URL returned by the previous request.
- The `existing` property is `true`.
### Test 4: Verify Redirection
Using the identifier generated in Test 2, execute the following command. Replace
`a3f291` with your actual identifier.
```bash
curl -i http://localhost:3000/a3f291
```
Expected response headers:
```http
HTTP/1.1 302 Found
Location: https://example.com/
```
The `Location` header identifies the website to which the application redirects
users. You do not need to follow the redirect to verify it.
### Test 5: Verify Invalid Input Handling
```bash
curl -i -X POST http://localhost:3000/api/shorten \
-H 'Content-Type: application/json' \
-d '{"url":"not-a-url"}'
```

## AI usage

Google Search AI was used for bug testing and general queries on different technologies.
