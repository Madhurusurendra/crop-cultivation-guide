FROM node:22-alpine
WORKDIR /app
ENV NODE_ENV=production
COPY package.json ./
COPY app.js ./
COPY public ./public
EXPOSE 3000
USER node
CMD ["npm", "start"]
