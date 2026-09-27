load("//tools/rules_nvim_lua:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "config",
    srcs = glob(["*.lua"]),
    visibility = [
        "//lua:__subpackages__",
        "//test:__subpackages__",
    ],
)
