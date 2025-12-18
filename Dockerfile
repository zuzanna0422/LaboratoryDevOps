FROM nginx:stable-alpine
ENV APP_ROOT=/usr/share/nginx/html
WORKDIR ${APP_ROOT}
COPY . ${APP_ROOT}
RUN find ${APP_ROOT} -name ".DS_Store" -delete
EXPOSE 80
STOPSIGNAL SIGTERM
CMD ["nginx", "-g", "daemon off;"]

