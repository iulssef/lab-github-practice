cmake_minimum_required(VERSION 3.21)
project(face_detect CXX)
set(CMAKE_CXX_STANDARD 17)
if(MSVC)
  add_compile_options(/utf-8)
endif()

find_package(OpenCV REQUIRED COMPONENTS core imgproc imgcodecs highgui objdetect)

add_executable(face_detect main.cpp)
target_include_directories(face_detect PRIVATE ${OpenCV_INCLUDE_DIRS})
target_link_libraries(face_detect PRIVATE ${OpenCV_LIBS})

if(WIN32)  # копируем DLL OpenCV рядом с exe
  add_custom_command(TARGET face_detect POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
            $<TARGET_RUNTIME_DLLS:face_detect> $<TARGET_FILE_DIR:face_detect>
    COMMAND_EXPAND_LISTS)
endif()
