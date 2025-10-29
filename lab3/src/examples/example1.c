#include <stdio.h>

int is_multiple_of_fifteen(int num){
	int is_multiple = num % 3 && num % 5;
	if(is_multiple)
		return 1;
	else
		return 0;
}

int main(){
	int n;
	printf("Enter a number: ");
	scanf("%d", &n);
	if(is_multiple_of_fifteen(n))
		printf("%d is multiple of 15.\n", n);
	else
		printf("%d isn't multiple of 15.\n", n);
	return 0;
}
