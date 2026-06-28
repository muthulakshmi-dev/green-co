FROM node:20-alpine

WORKDIR /usr/src/app

# Copy root package.json
COPY package*.json ./

# Copy and build shared library
COPY shared/package*.json ./shared/
RUN cd shared && npm install
COPY shared/ ./shared/
RUN cd shared && npm run build

# Receive service path and port as build arguments
ARG SERVICE_PATH
ARG SERVICE_PORT

ENV PORT=${SERVICE_PORT}
EXPOSE ${SERVICE_PORT}

# Copy and build target service
COPY ${SERVICE_PATH}/package*.json ./${SERVICE_PATH}/
RUN cd ${SERVICE_PATH} && npm install

COPY ${SERVICE_PATH}/ ./${SERVICE_PATH}/
RUN cd ${SERVICE_PATH} && npm run build

WORKDIR /usr/src/app/${SERVICE_PATH}

CMD ["npm", "start"]
