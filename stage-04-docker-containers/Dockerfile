FROM python:3.12-slim


RUN useradd --create-home appuser
WORKDIR /home/appuser/app


COPY app/app.py .
RUN chown -R appuser:appuser /home/appuser

USER appuser
EXPOSE 8000

CMD ["python3", "app.py"]
