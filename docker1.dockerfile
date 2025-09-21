FROM alpine/curl
# Enables making a Curl-based request.

RUN mkdir -p /usr/src/data && \
    touch /usr/src/data/save_file
# Creates a new directory and a file called 'save_file' where we will save the responses.

VOLUME ["/usr/src/data"] 
# VOLUME allows sharing data between containers and/or persist data across different container executions. 
# Without volumes the data stored in containers is lost as soon as the container is removed.
# /usr/src/data is set to be the place where the saved latency information will be stored.

WORKDIR /usr/src/app

COPY  callscript.sh .

CMD ["./callscript.sh"]
# Copies the run.sh script to the working directory and executes this script when starting the container
# Passes on the arguments "port", "secret key", and "external-ip" respectively to the run.sh script


##################################################


# Read data written to the host file:
# cat ./data/save_file
