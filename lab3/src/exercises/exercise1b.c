#include <stdio.h>


int main() {
	int n;
	printf("Enter a number: ");
	scanf("%d", &n);
	int i = 1;
	int sum = 0;
	while(i < n){
		sum += i;
		i++;
	}
	printf("The sum of the first %d numbers is: %d.\n", n, sum);
	return 0;
}
