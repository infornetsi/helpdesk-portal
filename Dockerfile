FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev || npm i --omit=dev
COPY . .
RUN mkdir -p uploads
ENV NODE_ENV=production
EXPOSE 3000
CMD ["node","helpdesk-portal.js"]
