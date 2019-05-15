#repo="/afs/cern.ch/work/e/edreyer/public/madgraph5atlasval"
repo="/home/edreyer/project/edreyer/madgraph5atlasval"
control="MadGraphControl_MGPy8EG_N30LO_A14N23LO_dmA_ll.py"
param='MadGraph_param_card_DMsimp_s_spin1.dat'
batch='true'

#Setup for EVNT generation
setupATLAS
asetup 19.2.5.34.2,MCProd,here

#JO loop
for channel in 'ee'; do # 'mumu'; do
#    for mass in '0p5' '1p0' '2p0'; do
    for mass in '2p5' '2p6' '2p7' '2p8' '2p9' '3p0' '3p1' '3p2' '3p3' '3p4' '3p5' '3p6' '3p7' '3p8' '3p9' '4p0' '4p1' '4p2' '4p3' '4p4' '4p5'; do

        cd ${repo}

        coupling='0p1'

        tag="${channel}_${mass}_${coupling}_DM"

        jobOptions="MC15.999999.MGPy8EG_N30LO_A14N23LO_DMsA_${channel}_mR${mass}_gSM${coupling}.py"

        #If JOs don't exist yet, make them!
        if [[ ! -f "share/${jobOptions}" ]]; then
            python makeJOs_DM.py "share/${jobOptions}"
        fi

        #Initialize work area

        #outdir="/afs/cern.ch/work/e/edreyer/public/madgraph5atlasval/run_${tag}/EVNT"
	outdir="/home/edreyer/scratch/DM/run_${tag}/EVNT"
        mkdir -p "${outdir}"
        cd "${outdir}"
        cp "${repo}/share/$control" "${repo}/share/$jobOptions" "${repo}/share/$param" .

        #Create EVNT file
        if   [[ $batch == "false" ]]; then
            Generate_tf.py --ecmEnergy=13000. --maxEvents=10000 --runNumber=999999 --firstEvent=1 --randomSeed=123456 --outputEVNTFile=EVNT.root --jobConfig=${jobOptions}

        elif [[ $batch == "true" ]]; then
	    cmd="sbatch --time=03:00:00 --account=ctb-stelzer --mem-per-cpu=2048M ${repo}/submit_cedar.sh ${repo} EVNT ${outdir} ${jobOptions} "
            echo ${cmd}
            #${cmd}

        fi

        cd ../../

    done
done
