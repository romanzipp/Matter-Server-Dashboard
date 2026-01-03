FROM nikolaik/python-nodejs:python3.12-nodejs20

WORKDIR /app

RUN git clone https://github.com/matter-js/python-matter-server.git .

RUN pip install --no-cache-dir -e .

WORKDIR /app/dashboard

RUN npm install

RUN cd /app && python3 scripts/generate_descriptions.py

EXPOSE 5010

CMD ["script/develop"]
