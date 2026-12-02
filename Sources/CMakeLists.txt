# CNetlink's header: the kernel's netlink definitions, imported
# implementation-only, so nothing outside these libraries needs it.
add_library(CNetlink INTERFACE)
target_include_directories(CNetlink INTERFACE
  ${CMAKE_CURRENT_SOURCE_DIR}/CNetlink/include)

netlink_add_library(Netlink)
target_link_libraries(Netlink
  PUBLIC
    Socket
    System
  PRIVATE
    CNetlink)

netlink_add_library(NetlinkGeneric)
target_link_libraries(NetlinkGeneric
  PUBLIC
    Netlink
  PRIVATE
    CNetlink)

netlink_add_library(Netlink80211)
target_link_libraries(Netlink80211
  PUBLIC
    Netlink
    NetlinkGeneric
  PRIVATE
    CNetlink)
