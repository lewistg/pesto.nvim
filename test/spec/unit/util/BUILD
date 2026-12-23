load("@rules_nvim//nvim:defs.bzl", "nvim_lua_test")

nvim_lua_test(
    name = "specs",
    srcs = glob([
        "*.lua",
    ]),
    deps = [
        "//lua/pesto/util",
    ],
)
