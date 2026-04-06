FROM debian:bookworm

ENV DEBIAN_FRONTEND = noninteractive
COPY repo_debian.list /etc/apt/sources.list.d/repo_debian.list

RUN apt-get update && \
    apt-get -y upgrade && \
    apt-get install -y nginx &&\
    rm -rf /var/lib/apt/lists/*
    
RUN rm -rf /var/www/* && \
    mkdir -p /var/www/company.com/img
    
COPY index.html /var/www/company.com/index.html
COPY images.jpg /var/www/company.com/img/images.jpg

RUN useradd -m vadim && \
    groupadd buslov && \
    usermod -aG buslov vadim

RUN chown -R vadim:buslov /var/www/company.com && \
    chmod -R 755 /var/www/company.com

RUN sed -i 's#/var/www/html#/var/www/company.com#g' /etc/nginx/sites-enabled/default

RUN sed -i 's/^user .*/user vadim;/' /etc/nginx/nginx.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
