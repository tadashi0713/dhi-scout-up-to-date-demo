# FROM node:20.19-alpine3.22
FROM demonstrationorg/dhi-node-tadashi:20.19-alpine3.22-dev@sha256:971fe178c8eba85041477ec9f2ad068edef952fe45055ac5092dd927d5e94cf2

ENV BLUEBIRD_WARNINGS=0 \
 NODE_ENV=production \
 NODE_NO_WARNINGS=1 \
 NPM_CONFIG_LOGLEVEL=warn \
 SUPPRESS_NO_CONFIG_WARNING=true

COPY package.json ./

RUN  apk add --no-cache npm \
&& npm i --no-optional \
&& npm cache clean --force \
&& apk del npm

COPY . /app

CMD ["node","/app/app.js"]

EXPOSE 3000
