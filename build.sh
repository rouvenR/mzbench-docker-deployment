docker build -t mzbench -f Dockerfile .
cd /border-project
docker save -o mzbench mzbench
cp /border-project/mzbench /home/randerer/mzbench_docker/
cd /home/randerer/mzbench_docker/