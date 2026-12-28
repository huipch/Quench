#ifndef QUENCH_SENSORS_H
#define QUENCH_SENSORS_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct QuenchTemperatureReader QuenchTemperatureReader;

typedef enum {
    QUENCH_TEMPERATURE_READER_OK = 0,
    QUENCH_TEMPERATURE_READER_INVALID_ARGUMENT = 1,
    QUENCH_TEMPERATURE_READER_ALLOCATION_FAILED = 2,
    QUENCH_TEMPERATURE_READER_SMC_UNAVAILABLE = 3,
    QUENCH_TEMPERATURE_READER_NO_CPU_SENSORS = 4,
    QUENCH_TEMPERATURE_READER_READ_FAILED = 5
} QuenchTemperatureReaderStatus;

QuenchTemperatureReaderStatus QuenchTemperatureReaderCreate(
    QuenchTemperatureReader **reader
);
QuenchTemperatureReaderStatus QuenchTemperatureReaderReadCPU(
    QuenchTemperatureReader *reader,
    double *temperatureCelsius
);
void QuenchTemperatureReaderDestroy(QuenchTemperatureReader *reader);

#ifdef __cplusplus
}
#endif

#endif
