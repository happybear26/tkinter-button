FROM fedora:44

RUN dnf -y install python3-devel python3-tkinter && dnf clean all

RUN mkdir /tkinter-button
COPY ./ /tkinter-button
WORKDIR /tkinter-button

ENTRYPOINT ["bash", "run.sh"]