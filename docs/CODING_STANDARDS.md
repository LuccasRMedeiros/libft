# Coding standards

This project should follow the "Norme V3" stablished by 42 (around 2021). See
that this library is not affiliated with the school itself, so i myself don't 
have any information about what the current "Norme" limits nowadays. Anyway, if 
you ever want to submit a PR to this project, you **have** to follow these 
instructions strictly.

## C standard

We use an "underset" of C99, meaning that we limit the features of the language
to write our code. You should restrict yourself to use only the following:

### Conditional structures

Only `if`, `else if` and `else`. **Do not** use ternary, `switch case` branches.

### Loop structures 

The only allowed loop is `while` and recursive functions. `do while` and `for`

**Do not** use labels and `goto` in any occasion, for any purpose. The code 
execution should be declarative;

## Indentation

After the declaration of a function or condition, the curly braces must always 
appear on the next line. Each line should be limited to the 80th column, and the 
indentation will always use 4-spaces tabulation.

Always add a single tabulation between function return type and its name, for
variables, ensure that their names have enough tabulations to align them, 
example:

```example.c 
char	*ft_foo(int a, int b)
{
	int		ab;
	char	*ab_str;

	ab = a + b;
	ab_str = ft_itoa(ab);
	return (ab_str);
}

```

Notice that in this "file", there is a empty new line. This should be present in 
every source file. Other indentation details present in the example that should 
be respected, always add one space between each operator and their left and 
right values, every return value must be encapsulated, the variables are 
declared in the beggining of the function but **never** initialized until the 
routine begins, leave a empty line separating the variable declaration and the 
routine. 

If you face a situation where a condition or function/parameter name end up 
occuping more than the limit of 80 columns, you can break lines, they count in 
the line limitation, so use it with care, prefer to use short (but descriptive)
names to avoid such situation.

The rule for "variable name alignment" is valid for structs and unions fields 
too.

Directives should be indented too. If any directive is inside a `ifdef`/`ifndef`
and `#endif` clause, you have to add one space per level between the '#' and the
clause key, example:

```example.h
#ifndef	__EXAMPLE_H__
# define	__EXAMPLE_H__

# include <unistd.h>

# define PI 3.14f 
# ifndef BUFFER_SIZE
#  define BUFFER_SIZE 42
# endif // BUFFER_SIZE

typedef struct ft_list
{
	void	*data;
	ft_list	*next;
} ft_list;

char	*ft_foo(int a, int b);

#endif // __EXAMPLE_H__
```

## Code style

A function can take the maximum of 4 named parameters, when no one is required, 
it should be prototyped with "void" (ex: `void ft_foo(void)`). Their signature
in their headers should prototype then using the same names for their 
parameters.

They can only have the maximum of 25 lines between the curly braces that delimit 
that function scope, any line feed inside the scope is counted, even the 
obligatory empty line separating variables declaration and routine.

You can use the total of 5 variables per function, they should not be 
initialized until the function routine begins.

## File structure 

Every library function should live in its own file, and each file can contain 
until 4 functions (the main one, and its auxiliary subroutines). The file should 
contain a commented header too.

### The 42 header

The following is a header that has to be present in each source file. It is not 
limited to ".c" and ".h" only, but the Makefiles too, or any other project 
relevant file.

```C 
/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_*filename*.*ext*                                :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: *dev ID* <*dev@email.com>                  +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: YYYY/MM/DD HH:mm:SS by *dev ID*          #+#    #+#             */
/*   Updated: YYYY/MM/DD HH:mm:SS by *dev ID*         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

```

This header should always follow this pattern, it have to have 11 lines, occupy
all the 80 limited columns, the first and last line should be filled with '*', 
the first and last columns have to have only the comment delimitators, (in the 
case of Makefiles and Bash scripts, they use '#'). Inside it, in the same
position of our example it should contain the filename, with its extension if 
applicable, two lines after, the indentification of the autor (without the '*'), 
alongside its e-mail. The creation date and time, which should follow the 
proposed format (YYYY/MM/DD - 4 digits long year, 2 digits long month, 2 digits 
long day of the month; HH:mm:SS - 2 digits long hour, 2 digits long minute, 
2 digits long seconds) followed by the indentification of the developer who 
**created** the file. Under it is the last update date and time and the author
of it. The "42" ascii art will always be present, in the same position, using
the same draw.

### C source order

After the 42 header, the file should be organized stricty following the order:
 - Headers inclusion
 - Macros definitions
 - Code scope global variables
 - File scope global variables 
 - Auxiliary functions (static functions)
 - The principal function 
 - Single empty file terminating it 

Between each described section you should add a empty line.
**NOTE:** When we mention "empty line" we mean it, white spaces other than 
"line feed" should not be present.

### C header order 

Some examples already give a spoiler on how headers should look like, but lets
reiforce that the 42 header should be present. As C headers are C code anyway, 
the 42 header use the same drawing of those of C source files.

The order in the header should be:
 - **Include guards**
 - Required headers inclusions
 - Macros definitions
 - Custom types
 - Program scope global variables 
 - Functions protypes

As in the [C source order](#c-source-order), each section is separated by a 
empty line, that should not contain any white space.

## Exceptions

The tests are not a core part of the project (i mean, they are important as the 
library itself), so they don't need to follow the coding standards, but is 
preferable to maintain the [code style](#code-style)
