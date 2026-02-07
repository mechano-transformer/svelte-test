FROM node:20

WORKDIR /app

COPY test-prj/package.json ./package.json

RUN npm install

COPY test-prj ./

EXPOSE 5173

CMD ["npm", "run", "dev", "--", "--host"]
