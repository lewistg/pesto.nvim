load("//tools/rules_nvim_lua:defs.bzl", "nvim_plugin")

nvim_plugin(
    name = "pesto.nvim",
    visibility = [
        "//visibility:public",
    ],
    deps = [
        "//lua/pesto",
        "//plugin",
        "//tools/pesto-bash-helpers:complete-bazel.sh",
    ],
)
