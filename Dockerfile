FROM python:3.15.3-alpine@sha256:79defbca72fb1a8063ec7d9e3da7d071d90ffffcb6b4672d3f86f49c3bafd161

WORKDIR /app

COPY requirements.txt ./

RUN pip install --no-cache-dir -r requirements.txt

COPY src/ .

CMD [ "python", "-u", "./main.py"]