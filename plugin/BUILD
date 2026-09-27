load("//tools/rules_nvim_lua:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "plugin",
    srcs = glob(["*.lua"]),
    visibility = [
        "//visibility:public",
    ],
    deps = [
        "//lua/pesto",
    ],
)
