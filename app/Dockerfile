FROM python:3.12-slim


RUN useradd --create-home --uid 10001 --shell /usr/sbin/nologin appuser


WORKDIR /app
COPY --chown=appuser:appuser logsum.py /app/logsum.py


RUN mkdir -p /out && chown -R appuser:appuser /out


USER appuser





ENTRYPOINT ["python", "/app/logsum.py"]