docker run --network="host" -d -p 4800:4800 --name mzbench_server mzbench
# docker exec -it -w /vmq_mzbench mzbench_server /app/mzbench/bin/mzbench run_local /vmq_mzbench/scenarios/1_to_1.bdl
# docker exec -it -w /vmq_mzbench mn.pub0 /app/mzbench/bin/mzbench run_local /vmq_mzbench/scenarios/1_to_1.bdl