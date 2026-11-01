load("//tools/rules_nvim_lua:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "quickfix",
    srcs = glob(["*.lua"]),
    visibility = [
        "//lua:__subpackages__",
        "//test/spec/unit/runner/quickfix:__subpackages__",
    ],
    deps = [
        "//lua/pesto/bazel",
        "//lua/pesto/logger",
        "//lua/pesto/util",
    ],
)
