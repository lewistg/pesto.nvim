load("@rules_nvim//nvim:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "pesto",
    srcs = glob(["*.lua"]),
    lua_path_root = "//lua:lua_path_root",
    visibility = [
        "//visibility:public",
    ],
    deps = [
        "//lua/pesto/bazel",
        "//lua/pesto/cli",
        "//lua/pesto/cli/bazel_bash_completion",
        "//lua/pesto/config",
        "//lua/pesto/logger",
        "//lua/pesto/runner",
        "//lua/pesto/runner/default",
        "//lua/pesto/runner/quickfix",
        "//lua/pesto/test",
        "//lua/pesto/util",
    ],
)
