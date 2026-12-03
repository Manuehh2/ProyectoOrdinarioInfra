FROM node:lts-alpine

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY index.js ./

ENV PORT=3000
EXPOSE 3000

USER node
CMD ["npm", "start"]