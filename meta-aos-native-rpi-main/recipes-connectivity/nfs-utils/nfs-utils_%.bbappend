# Upstream nfs.conf enables the NFS over RDMA listener (rdma=y), which fails on
# Raspberry Pi with "Unable to request RDMA services: Protocol not supported".
# Comment out both keys: "rdma=n" alone is not enough, as rpc.nfsd falls back to
# reading the rdma value as a port name.
do_install:append() {
    sed -i -e 's/^rdma=/# rdma=/' -e 's/^rdma-port=/# rdma-port=/' ${D}${sysconfdir}/nfs.conf
}
