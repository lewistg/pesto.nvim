load("//tools/rules_nvim_lua:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "bazel_bash_completion",
    srcs = glob(["*.lua"]),
    visibility = [
        "//lua:__subpackages__",
        "//test:__subpackages__",
    ],
    deps = [
        "//lua/pesto/config",
        "//lua/pesto/logger",
        "//lua/pesto/util",
    ],
)
