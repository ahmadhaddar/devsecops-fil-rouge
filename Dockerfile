FROM python:3.8
ENV PAYMENT_API_KEY=REDACTED_PAYMENT_API_KEY
ADD . /app
WORKDIR /app
RUN pip install -r app/requirements.txt
EXPOSE 5000
CMD python app/app.py
