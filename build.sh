#! /bin/bash

# Builds the libft project

build() {
	mkdir -p build 
	cd build 
	cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=ON ..
	make -j12
	mv libft.a compile_commands.json ..
    ctags -R --languages=C --exclude=.git --exclude=.ccls-cache --exclude=tests --exclude=docs --exclude=cmake --exclude=build .
}

clean() {
	rm -rf build 
	rm -f compile_commands.json 
	rm -f tags
}

case $1 in
	"--all")
		build 
		;;
	"--clean")
		clean
		;;
	"--fclean")
		clean
		rm -f libft.a 
		;;
	"--re")
		clean
		rm -f libft.a 
		build 
		;;
	*)
		echo "Invalid option, try '--all', '--clean', '--fclean' or '--re'"
		;;
esac
