FROM python:3.8-slim
WORKDIR /srv/kudos
RUN pip install --no-cache-dir pipenv
COPY Pipfile Pipfile.lock ./
RUN pipenv install --system --deploy
COPY app app
COPY client_secrets.json client_secrets.template.json
COPY docker-entrypoint.sh .
EXPOSE 4433
CMD ["sh", "docker-entrypoint.sh"]
