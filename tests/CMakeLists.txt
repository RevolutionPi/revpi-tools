# SPDX-License-Identifier: GPL-2.0-or-later
#
# SPDX-FileCopyrightText: 2025-2026 KUNBUS GmbH

set(copy_files
	Kyuafile
	resize_fs_test
	factory_reset_test
	test_env.sh
	revpi_config_test
	revpi_config_reference.json
)

foreach(file IN LISTS copy_files)
	configure_file(${file} ${file} COPYONLY)
endforeach()

configure_file(${PROJECT_SOURCE_DIR}/revpi-config/revpi-config revpi-config COPYONLY)
configure_file(
	${PROJECT_SOURCE_DIR}/revpi-config/revpi-config.bash-completion
	revpi-config.bash-completion
	COPYONLY
)

add_subdirectory(bin)
