docker stop ssmcp
docker rm ssmcp
docker run --name ssmcp --restart unless-stopped  -d -p 9009:9009 ssmcp
