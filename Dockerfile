FROM node:24-alpine AS builder

WORKDIR /frontend-app

COPY package*.json ./

RUN npm ci

COPY public ./public
COPY tsconfig.json ./
COPY tsconfig.app.json ./
COPY tsconfig.node.json ./
COPY vite.config.ts ./

RUN npm run build

FROM node:24-alpine AS production

WORKDIR /frontend-app

COPY --from=builder /frontend-app/public ./public
COPY --from=builder /frontend-app/vite.config.ts ./vite.config.ts
COPY --from=builder /frontend-app/node_modules ./node_modules
COPY --from=builder /frontend-app/package.json ./package.json

EXPOSE 5173

CMD ["npm", "run", "start"]