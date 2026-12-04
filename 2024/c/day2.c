#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include "unistd.h"
#include <limits.h>


char* file_get_content(char* filename);

int main(int argc, char **args)
{
    //char* cwd = getcwd(NULL, 0);
    //char buf[PATH_MAX];
    //sprintf(filename, "%s%s", cwd, "/../inputs/day2-test.txt");
    //char *filename = "../inputs/day2-test.txt";
    //char *inputname = "../inputs/day2-test.txt";
    char *inputname = "../inputs/day2.txt";
    //char* filename = realpath(inputname, buf);
    //printf("%s\n", buf);
	char* input = file_get_content(inputname);

	//char* str = input;
	//size_t count = 1;
	//while(*str) if (*str++ == '\n') ++count;

    int count = 5;
    long list1[5];
    //long int *list2 = calloc(count, sizeof(long int));

    int safeCount = 0;
	char* line = strtok(input, "\n");
	while(line != NULL)
	{
        char* endptr = NULL;
        char* nextptr = line;
        for(int i = 0; i < count; i++)
        {
            list1[i] = strtol(nextptr, &endptr, 0);
            nextptr = endptr;
        }
        int neg = list1[0] - list1[1] < 0;
        int safe = 1;
        for(int i = 0; i < count-1; i++)
        {
            long diff = list1[i] - list1[i+1];
            if (neg && !(-4 < diff && diff < 0)) {
                safe = 0;
            }
            if (!neg && !(4 > diff && diff > 0)) {
                safe = 0;
            }
        }

        //printf("neg: %d\n", neg);
        if(safe) {
            //printf("%s: safe\n", line);
            safeCount++;
        }

		line = strtok(NULL, "\n");
	}
    printf("\nSafeCount: %d\n", safeCount);
    free(input);
    return 0;
}

char* file_get_content(char* filename)
{
	long length = 0;
	char* buffer = 0;
	FILE *f = fopen(filename, "rb");
	if (!f)
	{
		perror("Error opening file");
		exit(1);
	}

	fseek(f, 0, SEEK_END);
	length = ftell(f);
	fseek(f, 0, SEEK_SET);
	buffer = malloc(length);
	if (!buffer)
	{
		perror("Error creating buffer for file content");
		exit(1);
	}
	fread(buffer, 1, length, f);
	fclose(f);

	return buffer;
}
