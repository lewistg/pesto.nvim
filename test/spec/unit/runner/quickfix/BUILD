load("@rules_nvim//nvim:defs.bzl", "nvim_lua_test")

nvim_lua_test(
    name = "specs",
    srcs = glob([
        "*_spec.lua",
    ]),
    deps = [
        "//lua/pesto/runner/quickfix",
        "//lua/pesto/util",
    ],
)
