repo="/afs/cern.ch/work/e/edreyer/public/madgraph5atlasval"
batch='true'

#Set up the validation step
setupATLAS
asetup 20.7.3.4,AtlasDerivation,here

#JO loop
for channel in 'ee' 'mumu'; do
    for mass in '0p5' '1p0' '2p0'; do

        coupling='0p01'

        cd ${repo}

        tag="${channel}_${mass}_${coupling}_DM"

        outdir="/afs/cern.ch/work/e/edreyer/public/madgraph5atlasval/run_${tag}/DAOD"
        mkdir -p "${outdir}"

        #EVNT --> DAOD
        if   [[ $batch == "false" ]]; then
            Reco_tf.py --inputEVNTFile "${outdir}/../EVNT/EVNT.root" --outputDAODFile "${tag}.root" --reductionConf TRUTH0

        elif [[ $batch == "true" ]]; then
            cmd="sbatch --time=01:00:00 --account=ctb-stelzer --mem-per-cpu=2048M ${repo}/submit_cedar.sh ${repo} DAOD ${outdir} ${tag} "
            echo ${cmd}
            #${cmd}

        fi

        cd ../../

    done
done
