docker build -t mzbench -f Dockerfile .
cd /border-project
docker save -o mzbench mzbench
cp /border-project/mzbench /home/randerer/mzbench-docker-deployment/
cd /home/randerer/mzbench-docker-deployment/