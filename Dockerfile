FROM python:3.12

WORKDIR /web

COPY ./main.py /web/main.py

# --when shell access is not there then env with aws access key and secret key--
# ENV AWS_ACCESS_KEY_ID=AKIA5Z7Q6X3J4Y2K5V3A                # environment variable is set within container shell
# ENV AWS_SECRET_ACCESS_KEY=3Z5k5J4Y2K5V3A5Z7Q6X3J4Y2K5V3A

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

ADD https://shashi-1707.s3.ap-south-1.amazonaws.com/index_old.html /web/      # remote object access
ADD ./main.py /web/main.py                                                    # copy local file to web
ADD ADD https://shashi-1707.s3.ap-south-1.amazonaws.com/index_old.tgz /web/   # remote object access & unzip within container

RUN 

EXPOSE 80

ENTRYPOINT ['/bin/bash', './runtime.sh']
#ENTRYPOINT ["python3", "/web/main.py"]   # main executable that is intended to run always
#CMD ["python3", "/web/main.py"]          # arguments that are easily overridden