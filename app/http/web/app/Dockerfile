FROM node:16-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
ARG REACT_APP_OKTA_ISSUER
ARG REACT_APP_OKTA_CLIENT_ID
ENV REACT_APP_OKTA_ISSUER=$REACT_APP_OKTA_ISSUER \
    REACT_APP_OKTA_CLIENT_ID=$REACT_APP_OKTA_CLIENT_ID \
    CI=false
RUN npm run build

FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 80
