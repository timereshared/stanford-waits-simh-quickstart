#!/bin/sh

# Script to build simh and install disks for WAITS

# Make the directories we will need
mkdir -p bin                    # Destination for simh binary
mkdir -p disks                  # Disks for WAITS
mkdir -p tapes                  # Optional tapes for WAITS

cd packages
cp sys.dart ../tapes

# Get open-simh and build it, if we have not done so yet
EXE=pdp10-ka
if [ ! -f "../bin/${EXE}" ]
then
    if [ ! -d "open-simh" ] ; then
        echo Fetching open-simh
        git clone https://github.com/open-simh/simh.git open-simh
    fi

    # Build open-simh. Note we only need pdp10-ka so no need to build more.
    cd open-simh
    echo Building open-simh
    # Test effect of SDL not present via make NOVIDEO=1 ${EXE}
    make ${EXE}
    if [ ! -f "BIN/${EXE}" ]
    then
        echo "*** simh did not compile successfully"
        exit 1
    fi
    cp BIN/${EXE} ../../bin
    cd ..
fi

# Fetch the WAITS disk images from sailing-on-arpanet
if [ ! -d "sailing-on-arpanet" ]
then
    echo "Fetching disks from sailing-on-arpanet"
    git clone https://github.com/larsbrinkhoff/sailing-on-arpanet.git
fi

echo "Installing disks"
cd ../disks
SOURCE=../packages/sailing-on-arpanet
for f in ${SOURCE}/*.bz2; do
    bunzip2 -fc "$f" > $(basename "${f%.bz2}")
done

echo "Installing boot loader"
cp ${SOURCE}/[K17,SYS]/SYSTEM.DMP .

cd ..
echo ""

echo "Loading extra files"
./bin/${EXE} load.ini

echo 'show version' | ./bin/${EXE}  | grep -qi 'no video support' 
if [ $? -eq 0 ]
then
    echo "*** SDL is not supported by this build of simh."
    echo "This will prevent the display terminals from working."
    echo "See the README file for advice on how to proceed."
    exit 1
fi

echo ""
echo "simh and WAITS have been set up. Execute ./run.sh"
