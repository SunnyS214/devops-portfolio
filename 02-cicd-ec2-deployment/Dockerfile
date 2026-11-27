
FROM node:22-alpine

WORKDIR /app

COPY app/server.js ./server.js

ENV PORT=3000
ENV NODE_ENV=production

EXPOSE 3000

USER node

CMD ["node", "server.js"]

