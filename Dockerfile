FROM devkitpro/devkitarm:latest

# bannertool uses git:// for the buildtools submodule. GitHub disabled this protocol in 2022 because it's unencrypted
RUN git config --global url."https://github.com/".insteadOf git://github.com/

# Install bannertool
RUN git clone --recursive https://github.com/Epicpkmn11/bannertool /tmp/bannertool && \
    cd /tmp/bannertool && \
    make && \
    find output -name bannertool -type f -exec cp {} /opt/devkitpro/tools/bin/ \; && \
    rm -rf /tmp/bannertool

# Install makerom
RUN git clone https://github.com/3DSGuy/Project_CTR /tmp/ctr && \
    cd /tmp/ctr/makerom && \
    make && \
    cp bin/makerom /opt/devkitpro/tools/bin/ && \
    rm -rf /tmp/ctr
