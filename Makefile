NAME=		libft.a

########

CC=			cc

CFLAGS+=	-Wall -Wextra -Werror

BNS=		.bonus

##########

DIRS=		.

SRC=		ft_isalpha.c ft_isdigit.c ft_isalnum.c ft_isascii.c ft_isprint.c	\
		ft_strlen.c ft_memset.c ft_bzero.c ft_memcpy.c ft_memmove.c	\
		ft_strlcpy.c ft_strlcat.c ft_toupper.c ft_tolower.c ft_strchr.c	\
		ft_strrchr.c ft_strncmp.c ft_memchr.c ft_strnstr.c ft_atoi.c \
		ft_strdup.c ft_calloc.c ft_memcmp.c ft_substr.c ft_strjoin.c \
		ft_strtrim.c ft_split.c ft_itoa.c ft_strmapi.c ft_striteri.c \
		ft_putchar_fd.c ft_putstr_fd.c ft_putendl_fd.c ft_putnbr_fd.c

SRCS=		${SRC}

#SRCS=	${addprefix ${DIRS},${SRC}}

######

SRC2=		ft_lstnew.c ft_lstadd_front.c ft_lstsize.c ft_lstlast.c	ft_lstadd_back.c \
		ft_lstdelone.c ft_lstclear.c ft_lstiter.c ft_lstmap.c


SRCS2=		${SRC2:.c=_bonus.c}


#SRCS2=	${addprefix ${DIRS},${SRC2}}

##########

DIRH=		.	

HEAD=		libft.h

HEADS=		${HEAD}

#########

OBJS=		${SRCS:.c=.o}

OBJS2=		${SRCS2:.c=.o}

##########

all:		${NAME}
	
${NAME}: 	${OBJS}
			ar -rcs $@ $^

clean:		
			rm -f ${OBJS} ${OBJS2} .bonus

fclean:		clean
			rm -f ${NAME}	

re:			fclean all


bonus:		${BNS}
	
	
${BNS}:		${OBJS2} ${OBJS}
			ar -rcs ${NAME} ${OBJS2} ${OBJS}
			touch ${BNS}

###########

${DIRS}%.o:	${DIRS}%.c ${HEADS} 
			${CC} ${CFLAGS} -I ${DIRH} -c $< -o $@

.PHONY: 	all clean fclean re bonus
