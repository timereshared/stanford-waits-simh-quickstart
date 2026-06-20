#!/bin/sh

# Start the pdp10-ka emulator and run WAITS

if [ ! -f bin/pdp10-ka ]
then
    echo "No emulator binary. You need to execute ./build.sh first"
    exit 1
fi

if [ ! -f disks/SYS000.ckd ]
then
    echo "No disks set up. You need to execute ./build.sh first"
    exit 1
fi

bin/pdp10-ka run.ini

