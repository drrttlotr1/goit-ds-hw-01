FROM python:3.14

ENV APP_HOME=/app

WORKDIR $APP_HOME
VOLUME /data

COPY pyproject.toml $APP_HOME/pyproject.toml
COPY poetry.lock $APP_HOME/poetry
COPY addressbook.py $APP_HOME/addressbook.py

RUN pip install --no-cache-dir poetry
RUN poetry config virtualenvs.create false && poetry install --no-interaction --no-ansi

ENTRYPOINT ["python", "addressbook.py"]
