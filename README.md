# dockerContainers

docker compose files with useful settings for diffetent applications.


if there is any environmental variable 
( ${environmental_variable} )
in `docker-compose.yml`
it needs a .env file with those values.
review example.env rename to .env and edit.
Review if attached folders exist

Some times uses a yml file for the same image, but different (in this case model)

```
docker compose -f [yml file path] up 
```

## nordvpn-chromium
isolated browser with vpn
allow use local services in host
and use this isolated browser for 
my country services when I am abroad
(library, country services)

## chromium-vpn 
isolated browser with vpn 
allow use local services in host 
and use this isolated browser when I need

## ovms-llm
open vino model server - large language models
run OpenVINO models 

## vulkan-server
llama-server
run gguf models (gpu or cpu)

