# Node.js runtime Image being Pulled
FROM node:26-alpine

# Setting the project directory as working
WORKDIR /usr/src/app


COPY package*.json ./

RUN npm install

copy . .

EXPOSE 3000

CMD ["node", "server.js"]
