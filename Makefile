component = frontend

.PHONY: build run docker-build clean

build:
	npm install && npm run build

run:
	npm run dev

docker-build:
	docker build -t 241227969816.dkr.ecr.us-east-1.amazonaws.com/$(component) .
	docker push 241227969816.dkr.ecr.us-east-1.amazonaws.com/$(component):latest

clean:
	rm -rf node_modules .next

helm-install:
	helm repo add roboshop s3://rdbh3-helm/ --force-update
	helm repo update
	helm upgrade -i $(component) roboshop/roboshop -f helm/$(env).yaml