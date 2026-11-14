load("//tools/rules_nvim_lua:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "test",
    srcs = glob(["*.lua"]),
    visibility = [
        "//lua:__subpackages__",
        "//test:__subpackages__",
    ],
    deps = [
        "//lua/pesto/util",
        "//tools/rules_nvim_lua/lua/rlocation",
        "//tools/rules_nvim_lua/lua/rules_nvim_test/suite",
    ],
)
