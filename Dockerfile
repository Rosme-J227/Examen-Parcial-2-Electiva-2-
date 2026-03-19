FROM ubuntu:24.04

RUN apt update && apt install -y openssh-server sudo python3 nginx


RUN useradd -ms /bin/bash ansible \
    && echo 'ansible:ansible' | chpasswd \
    && adduser ansible sudo \
    && echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

RUN mkdir /var/run/sshd

EXPOSE 22 80

CMD /usr/sbin/sshd && nginx -g 'daemon off;'