repo="/afs/cern.ch/work/e/edreyer/public/madgraph5atlasval"
control="MadGraphControl_MGPy8EG_N30LO_A14N23LO_dmA_ll.py"
param='MadGraph_param_card_DMsimp_s_spin1.dat'
batch='true'

#Setup for EVNT generation
setupATLAS
asetup 19.2.5.34.2,MCProd,here

#JO loop
for channel in 'ee' 'mumu'; do
    for mass in '0p5' '1p0' '2p0'; do

        cd ${repo}

        coupling='0p03'

        tag="${channel}_${mass}_${coupling}_DM"

        jobOptions="MC15.999999.MGPy8EG_N30LO_A14N23LO_DMsA_${channel}_mR${mass}_gSM${coupling}.py"

        #If JOs don't exist yet, make them!
        if [[ ! -f "share/${jobOptions}" ]]; then
            python makeJOs_DM.py "share/${jobOptions}"
        fi

        #Initialize work area

        outdir="/afs/cern.ch/work/e/edreyer/public/madgraph5atlasval/run_${tag}/EVNT"
        mkdir -p "${outdir}"
        cd "${outdir}"
        cp "${repo}/share/$control" "${repo}/share/$jobOptions" "${repo}/share/$param" .

        #Create EVNT file
        if   [[ $batch == "false" ]]; then
            Generate_tf.py --ecmEnergy=13000. --maxEvents=10000 --runNumber=999999 --firstEvent=1 --randomSeed=123456 --outputEVNTFile=EVNT.root --jobConfig=${jobOptions}

        elif [[ $batch == "true" ]]; then
	    cmd="sbatch --time=02:00:00 --account=ctb-stelzer --mem-per-cpu=2048M ${repo}/submit_cedar.sh ${repo} ${outdir} ${jobOptions} "
            echo ${cmd}
            #${cmd}

        fi

        cd ../../

    done
done
