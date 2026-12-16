FROM python:3.15.3-alpine@sha256:175553738f1ad1983687e70147f7d76a60b7ae3a9adc642666f776f84db07484

WORKDIR /app

COPY requirements.txt ./

RUN pip install --no-cache-dir -r requirements.txt

COPY src/ .

CMD [ "python", "-u", "./main.py"]