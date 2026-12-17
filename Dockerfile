FROM ruby:3.4 AS build
WORKDIR /site
RUN gem install jekyll -v 4.4.1 --no-document
COPY content/ ./
RUN JEKYLL_ENV=production jekyll build --strict_front_matter

FROM caddy:2-alpine
COPY Caddyfile /etc/caddy/Caddyfile
COPY --from=build /site/_site/ /srv/
EXPOSE 8080
