load("//tools/rules_nvim_lua:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "foo",
    srcs = [
        "init.lua",
    ],
    visibility = [
        "//tools/rules_nvim_lua/tests/nvim_plugin:__subpackages__"
    ]
)
