FROM node:16

ENV MONGODB_CONNECTION_PROTOCOL mongodb+srv
ENV MONGODB_DB_NAME gha-demo1
# ENV MONGODB_CLUSTER_ADDRESS cluster0.ntrwp.mongodb.net
ENV MONGODB_CLUSTER_ADDRESS cluster0.ge3vz5o.mongodb.net
ENV MONGODB_USERNAME kosta
# ENV MONGODB_PASSWORD eI3R3UfNlJgWJe17
ENV MONGODB_PASSWORD eWhtaRbnZyOvGhwp

WORKDIR /app

COPY package*.json .

RUN npm install

COPY . .

CMD ["npm", "start"]