# mod-asc-artifact
#
# 飞升神器：12 节点树 + 20 格能力转化 + 24 条自选词条的服务端实现。
# 四个源文件（AscArtifactMgr + 宠物镜像 AscPetEcho + 脚本注册 + loader），
# 不依赖 mod-skill-att，也不改 core 源码。
#
# 镜像分身（AscPlayerBot）与 CoA 轮换表已整体迁到 mod-asc-companion。

AC_ADD_SCRIPT("${CMAKE_CURRENT_LIST_DIR}/src/AscArtifactMgr.cpp")
AC_ADD_SCRIPT("${CMAKE_CURRENT_LIST_DIR}/src/AscPetEcho.cpp")
AC_ADD_SCRIPT("${CMAKE_CURRENT_LIST_DIR}/src/asc_artifact_scripts.cpp")
AC_ADD_SCRIPT("${CMAKE_CURRENT_LIST_DIR}/src/asc_artifact_loader.cpp")
AC_ADD_SCRIPT("${CMAKE_CURRENT_LIST_DIR}/src/asc_artifact_object.cpp")
