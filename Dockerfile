# FROM node:24.13.0-slim
FROM dhi.io/node:24.13.0-debian13-dev@sha256:718a3be75bc28f1ebfac3463cf0e0e1e4d228ca344c80dcc1a3f267bcc46efb9

ENV BLUEBIRD_WARNINGS=0 \
    NODE_ENV=production \
    NODE_NO_WARNINGS=1 \
    NPM_CONFIG_LOGLEVEL=warn \
    SUPPRESS_NO_CONFIG_WARNING=true

WORKDIR /app

COPY package.json ./

RUN npm i --no-optional \
    && npm cache clean --force

COPY . .

CMD ["node", "app.js"]

EXPOSE 3000
