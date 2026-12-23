load("@rules_nvim//nvim:defs.bzl", "nvim_plugin")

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
