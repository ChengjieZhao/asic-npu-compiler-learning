cmake_minimum_required(VERSION 3.20)
project(ToyChapters LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
find_package(MLIR REQUIRED CONFIG)
list(APPEND CMAKE_MODULE_PATH "${MLIR_CMAKE_DIR}" "${LLVM_CMAKE_DIR}")
include(TableGen)
include(AddLLVM)
include(AddMLIR)

include_directories(SYSTEM ${LLVM_INCLUDE_DIRS} ${MLIR_INCLUDE_DIRS})
add_definitions(${LLVM_DEFINITIONS})

# Keep each chapter's sources and generated headers in its own target.
function(add_toy_chapter name)
  cmake_parse_arguments(CHAPTER "" "" "DEPENDS" ${ARGN})
  add_executable(${name} ${CHAPTER_UNPARSED_ARGUMENTS})
  if(CHAPTER_DEPENDS)
    add_dependencies(${name} ${CHAPTER_DEPENDS})
  endif()
  llvm_update_compile_flags(${name})
  target_link_libraries(${name} PRIVATE LLVM)
endfunction()

set(MLIR_ENABLE_EXECUTION_ENGINE ON)
foreach(chapter RANGE 1 6)
  add_subdirectory("${TOY_SOURCE}/Ch${chapter}" "Ch${chapter}")
endforeach()
