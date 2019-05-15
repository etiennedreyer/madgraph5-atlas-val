#Set up the validation step
cd source/MCVal
source Setup.sh
#make clean
#make

mkdir events_DM

#JO loop
for channel in 'ee' 'mumu'; do
    for mass in '0p5' '1p0' '2p0'; do

        coupling='0p02'

        tag="${channel}_${mass}_${coupling}_DM"

        rundir="../../run_${tag}"
        mkdir "${rundir}/MCVAL"

        daod="${rundir}/DAOD/DAOD_TRUTH0_${tag}.root"
        xsec="$(python ../../parseXsec.py ${rundir}/EVNT/log.generate)"
        width="$(python ../../parseWidth.py ${rundir}/EVNT/ParticleData.local.xml)"

        #Run validation
        ./MC15Validation ${daod} ${mass} ${width} ${coupling} ${xsec}

        mv "events.root" "${rundir}/MCVAL/events_${tag}.root"

    done
done

cd ../../
