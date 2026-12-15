# setuptools 82 dropped pkg_resources, so python3-pkg-resources is not provided
# anymore. kuksa-client doesn't use it: it uses importlib.metadata instead.
RDEPENDS:${PN}:remove = "python3-pkg-resources"
