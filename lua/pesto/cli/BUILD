load("//tools/rules_nvim_lua:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "cli",
    srcs = glob(["*.lua"]),
    visibility = [
        "//lua:__subpackages__",
        "//test:__subpackages__",
    ],
    deps = [
        "//lua/pesto/bazel",
        "//lua/pesto/config",
        "//lua/pesto/logger",
        "//lua/pesto/runner",
        "//lua/pesto/util",
    ],
)
