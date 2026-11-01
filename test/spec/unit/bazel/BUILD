load("//tools/build_rules:bazel_test_repo_fixture.bzl", "bazel_test_repo_fixture")
load("//tools/rules_nvim_lua:defs.bzl", "nvim_lua_test")

nvim_lua_test(
    name = "specs",
    srcs = glob([
        "*_spec.lua",
    ]),
    data = [
        ":build_event_tree_spec_fixtures",
        ":package_spec_fixtures",
        ":repo_spec_example_repo_fixture",
    ],
    lua_path_roots = [
        "//lua:lua_path_root",
    ],
    deps = [
        "//lua/pesto/bazel",
        "//lua/pesto/util",
        "//tools/rules_nvim_lua/lua/rlocation",
    ],
)

bazel_test_repo_fixture(
    name = "package_spec_fixtures",
    srcs = glob([
        "package_spec_fixtures/**/*",
    ]),
)

bazel_test_repo_fixture(
    name = "repo_spec_example_repo_fixture",
    srcs = glob([
        "repo_spec_example_repo_fixture/**/*",
    ]),
)

filegroup(
    name = "build_event_tree_spec_fixtures",
    srcs = glob([
        "build_event_tree_spec_fixtures/**/*",
    ]),
)
