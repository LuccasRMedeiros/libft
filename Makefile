# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: lrocigno <lrocigno@student.42sp.org.br>    +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2021/02/16 12:00:43 by lrocigno          #+#    #+#              #
#    Updated: 2022/01/16 12:23:06 by lrocigno         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = libft.a

FLAGS = -Wall -Wextra -Werror -g

GCC = gcc

ARCHV = ar -rcs

MSG_DONE = echo "-- Done!\n"

RULE = all

MAKE_EXT = make --no-print-directory -C $(MODULE) $(RULE)

SRC =	.src/ft_atoi.c \
		.src/ft_atol.c \
		.src/ft_bzero.c \
		.src/ft_calloc.c \
		.src/ft_destroyer.c \
		.src/ft_dlstadd.c \
		.src/ft_dlstadd_circle.c \
		.src/ft_dlstcircle.c \
		.src/ft_dlstclear.c \
		.src/ft_dlstclear_circle.c \
		.src/ft_dlstdelone_circle.c \
		.src/ft_dlstfirst.c \
		.src/ft_dlstinsert.c \
		.src/ft_dlstlast.c \
		.src/ft_dlstnew.c \
		.src/ft_dlstpop_circle.c \
		.src/ft_dlstsize_circle.c \
		.src/ft_dtox.c \
		.src/ft_fprintf.c \
		.src/ft_fprintf/pf_delfspec.c \
		.src/ft_fprintf/pf_newfspec.c \
		.src/ft_fprintf/pf_numparser.c \
		.src/ft_fprintf/pf_refine_long_weights.c \
		.src/ft_fprintf/pf_refine_weights.c \
		.src/ft_fprintf/pf_settype.c \
		.src/ft_fprintf/pf_textformat.c \
		.src/ft_fprintf/pf_txtparser.c \
		.src/ft_gnl.c \
		.src/ft_gnl_multithread.c \
		.src/ft_hexlen.c \
		.src/ft_intlen.c \
		.src/ft_isalnum.c \
		.src/ft_isalpha.c \
		.src/ft_isascii.c \
		.src/ft_isdigit.c \
		.src/ft_isprint.c \
		.src/ft_itoa.c \
		.src/ft_lstadd_back.c \
		.src/ft_lstadd_front.c \
		.src/ft_lstclear.c \
		.src/ft_lstclear_circle.c \
		.src/ft_lstcircle.c \
		.src/ft_lstdelone.c \
		.src/ft_lstiter.c \
		.src/ft_lstlast.c \
		.src/ft_lstmap.c \
		.src/ft_lstnew.c \
		.src/ft_lstsize.c \
		.src/ft_ltoa.c \
		.src/ft_ltox.c \
		.src/ft_memccpy.c \
		.src/ft_memchr.c \
		.src/ft_memcmp.c \
		.src/ft_memcpy.c \
		.src/ft_memmove.c \
		.src/ft_memset.c \
		.src/ft_putchar_fd.c \
		.src/ft_putendl_fd.c \
		.src/ft_putnbr_fd.c \
		.src/ft_putstr_fd.c \
		.src/ft_reallocncat.c \
		.src/ft_split.c \
		.src/ft_strchr.c \
		.src/ft_strcomb.c \
		.src/ft_strdup.c \
		.src/ft_strjoin.c \
		.src/ft_strlcat.c \
		.src/ft_strlcpy.c \
		.src/ft_strlen.c \
		.src/ft_strmapi.c \
		.src/ft_strncmp.c \
		.src/ft_strnstr.c \
		.src/ft_strrchr.c \
		.src/ft_strstrlen.c \
		.src/ft_strtrim.c \
		.src/ft_substr.c \
		.src/ft_tolower.c \
		.src/ft_toupper.c \
		.src/ft_uintlen.c \
		.src/ft_utoa.c \

OBJ = $(SRC:%.c=%.o)

%.o: %.c
	$(GCC) $(FLAGS) -c $< -o $@

$(NAME): $(OBJ)
	$(ARCHV) $(NAME) $(OBJ)

all: $(NAME)

clean:
	rm -f $(OBJ)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re
