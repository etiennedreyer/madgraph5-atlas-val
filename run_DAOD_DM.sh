#Set up the validation step
setupATLAS
asetup 20.7.3.4,AtlasDerivation,here

#JO loop
for channel in 'ee' 'mumu'; do
    for mass in '0p5' '1p0' '2p0'; do

        coupling='0p02'

        tag="${channel}_${mass}_${coupling}_DM"

        cd "run_${tag}"
        mkdir "DAOD"
        cd "DAOD"
        evnt="../../run_${tag}/EVNT/EVNT.root"

        #EVNT --> DAOD
        Reco_tf.py --inputEVNTFile ${evnt} --outputDAODFile "${tag}.root" --reductionConf TRUTH0

        cd ../../

    done
done
