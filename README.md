# LIBFT

This is a library meant to be a replacement for libc, in the sense that the 
functions it provides should be replacements for libc ones, and do not relly
on anything else than syscalls, inline asm whenever necessary or just pure C 
syntax. It is compiled with GCC and is POSIX compliant.

## Building

Build should be simple. It has its CMakeLists.txt and a bash script for
convinience. The bash script performs all the necessary steps to build, clean, 
and rebuild the project, use the commands: `--all` to build and move the wanted 
build artifacts to the root of the porject; `--clean` to clean the build 
artifacts except for the library archive; `--fclean` to clean **all** the build 
artifacts, **including** the library archive; `--re` to rebuild everything.

## License

This project is under MIT license, so you can use at your will.
