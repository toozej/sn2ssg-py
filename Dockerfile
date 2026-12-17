FROM python:3.15-slim AS base
RUN pip install sncli==0.4.4 requests

WORKDIR /app
COPY sn2ssg.py /app/
COPY templates /app/templates

ENTRYPOINT [ "python", "/app/sn2ssg.py" ]
