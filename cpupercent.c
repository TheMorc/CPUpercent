#include <stdio.h>
#include <stdlib.h>

// cpupercent.c
// 7.2.2024 Richard Gracik

int main(int argc, char *argv[]) {
    FILE *file;
    char path[100];
    int freq, time, total_time = 0;

    if (argc != 2){
        printf("Illegal amount of arguments\n");
        return 1;
    }

    int core_numer = atoi(argv[1]);
    sprintf(path, "/sys/devices/system/cpu/cpu%d/cpufreq/stats/time_in_state", core_numer);
    file = fopen(path, "r");
    if (file == NULL) {
        printf("Error opening file\n");
        return 1;
    }

    while (fscanf(file, "%d %d", &freq, &time) != EOF) {
        total_time += time;
    }

    fseek(file, 0, SEEK_SET);

    while (fscanf(file, "%d %d", &freq, &time) != EOF) {
        float percent = ((float)time / total_time) * 100;
        if (time/100/60 >= 60)
		printf("%.2f%% (%d min) @ %d MHz\n", percent, time/100/60, freq/1000);
    }

    fclose(file);

    return 0;
}
