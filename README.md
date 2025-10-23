# libft

A custom C library made for 42 projects. It re-implements standard C functions and provides extra utilities like linked list handling.

## Build

```bash
make
```

This creates a `libft.a` static library.

## Usage

Include the header and link the library:

```c
#include "libft.h"
```

Compile with:

```bash
make
```

## Contents

### Mandatory part

* Character checks: `ft_isalpha`, `ft_isdigit`, etc.
* String and memory: `ft_strlen`, `ft_memcpy`, `ft_strlcpy`, etc.
* Conversion: `ft_atoi`, `ft_itoa`
* Allocation: `ft_calloc`, `ft_strdup`

### Bonus part

Linked list functions:

* `ft_lstnew`, `ft_lstadd_front`, `ft_lstsize`, `ft_lstlast`, `ft_lstadd_back`, `ft_lstdelone`, `ft_lstclear`, `ft_lstiter`, `ft_lstmap`

## Project structure

```
libft/
├── Makefile
├── libft.h
├── *.c
└── libft.a
```

