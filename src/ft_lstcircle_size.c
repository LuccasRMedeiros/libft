/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_lstcircle_size.c                                :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: lrocigno <lrocigno@student.42sp.org.br>    +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2021/11/06 16:01:30 by lrocigno          #+#    #+#             */
/*   Updated: 2026/11/06 22:51:00 by Luccas           ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "libft.h"

/*
** Iterate through a circle linked list.
*/

int	ft_lstcircle_size(t_list *list)
{
	const t_list	*head;
	int				n;

	head = list;
	n = 0;
	while (list != head)
	{
		list = list->next;
		++n;
	}
	return (n);
}
