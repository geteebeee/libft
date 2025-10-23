/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_atoi.c                                          :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: gorg <gorg@student.hive.fi>                +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/04/17 18:31:26 by gorg              #+#    #+#             */
/*   Updated: 2024/05/05 18:49:35 by gorg             ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

int	ft_atoi(const char *str)
{
	int		res;
	int		s;
	char	*p;

	s = 1;
	res = 0;
	while ((*str >= 9 && *str <= 13) || *str == 32)
		str++;
	if (*str == '-' || *str == '+')
	{
		if (*str == '-')
			s *= -1;
		str++;
	}
	while (*str == '0')
		str++;
	p = (char *)str;
	while (*str >= '0' && *str <= '9')
		res = res * 10 + (*str++ - '0');
	if (str - p >= 20 && s == 1)
		return (-1);
	else if (str - p >= 20 && s == -1)
		return (0);
	return (s * res);
}
