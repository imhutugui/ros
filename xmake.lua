-- project
set_project("rosbag")

-- set xmake minimum version
set_xmakever("2.8.2")

-- set project version
set_version("0.1", {build = "%Y%m%d", soname = true})

-- set warning all as error
set_warnings("all", "error")

-- set language: c99
set_languages("c11", "c++17")

-- add build modes
add_rules("mode.release", "mode.debug", "mode.profile")
if is_mode("debug") then
    add_defines("__tb_debug__")
end

add_requires("bzip2", "lz4", {configs = {shared = true}})
add_requires("boost", {configs = {system = true}})

-- for the windows platform (msvc)
if is_plat("windows") then
    if is_mode("debug") then
        set_runtimes("MDd")
    else
        set_runtimes("MD")
    end
end

target("rosbag")
    set_kind("shared")
    set_languages("c11", "c++17")
    add_includedirs("include")
    add_includedirs("console_bridge/include")
    add_includedirs("roscpp_core/cpp_common/include")
    add_includedirs("roscpp_core/rostime/include")
    add_includedirs("roscpp_core/roscpp_serialization/include")
    add_includedirs("roscpp_core/roscpp_traits/include")
    add_includedirs("ros_comm/utilities/roslz4/include")
    add_includedirs("ros_comm/tools/rosbag_storage/include")
    add_files("console_bridge/src/*.cpp")
    add_files("roscpp_core/cpp_common/src/*.cpp")
    add_files("roscpp_core/roscpp_serialization/src/*.cpp")
    add_files("roscpp_core/rostime/src/*.cpp")
    add_files("ros_comm/tools/rosbag_storage/src/*.cpp")
    add_files("ros_comm/utilities/roslz4/src/*.c|_*.c")
    add_defines("console_bridge_EXPORTS", "ROS_BUILD_SHARED_LIBS", "rosbag_EXPORTS", "rostime_EXPORTS", "cpp_common_EXPORTS", "roscpp_serialization_EXPORTS", "_WIN32")
    add_packages("bzip2", "lz4", "boost")