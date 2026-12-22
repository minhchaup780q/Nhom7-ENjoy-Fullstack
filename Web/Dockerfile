FROM node:22-bookworm-slim AS build
WORKDIR /app
ARG APP
COPY ${APP}/package.json ${APP}/package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY ${APP}/ ./
ARG VITE_GOOGLE_CLIENT_ID
# Produce the static bundle. Type checking remains in npm run build.
RUN ./node_modules/.bin/vite build

FROM nginx:stable-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist/ /usr/share/nginx/html/
EXPOSE 80
