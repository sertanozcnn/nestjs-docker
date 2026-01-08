FROM node:22-slim

WORKDIR /app

# Install procps for ps command (required by NestJS CLI watch mode)
RUN apt-get update && \
    apt-get install -y procps && \
    rm -rf /var/lib/apt/lists/*

COPY package.json package-lock.json /app/

RUN npm install && \
    rm -rf /tmp/* /var/tmp/*

COPY ./docker-utils/entrypoint/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

COPY . /app

EXPOSE 3000

ENV TYPEORM_MIGRATION=DISABLE
ENV NPM_INSTALL=DISABLE
CMD npm run start:dev
