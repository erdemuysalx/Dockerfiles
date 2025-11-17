FROM erdemuysalx/px4-dev-autopilot-avoidance

RUN sudo apt-get update -y &&\
    sudo apt-get install python3.8 python3-setuptools python3.8-dev python3-pip curl -y &&\
    sudo update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.6 1 &&\
    sudo update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.7 2 &&\
    sudo update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.8 3 &&\
    curl https://bootstrap.pypa.io/pip/3.8/get-pip.py -o get-pip.py &&\
    sudo python3 get-pip.py --force-reinstall &&\
    rm get-pip.py
#&&\
# sudo -H pip3 install --upgrade pip

#Setting up the current tool 
COPY ./requirements.txt /src/aerialist/requirements.txt
WORKDIR /src/aerialist/
RUN pip3 install -r requirements.txt
RUN pip3 install --upgrade anyio==3.5.0
COPY . .
RUN chmod +x ./aerialist/__main__.py
COPY ./template.env ./.env
RUN mkdir -p /io/ ./results/logs/ tmp/

# ENTRYPOINT [ "./run.py" ]
# CMD [ "--help" ]