control="MadGraphControl_MGPy8EG_N30LO_A14N23LO_dmA_ll.py"
param='MadGraph_param_card_DMsimp_s_spin1.dat'

#Setup for EVNT generation
setupATLAS
asetup 19.2.5.34.2,MCProd,here

#JO loop
for channel in 'mumu'; do
#    for mass in '500' '1000' '3000'; do

        jobOptions="MC15.999999.MGPy8EG_N30LO_A14N23LO_DMsA_${channel}_mR0p1_gSM0p02.py"

        #Initialize work area
        mkdir "run_${channel}_DM"
        cd "run_${channel}_DM"
        cp "../share/$control" "../share/$jobOptions" "../share/$param" .

        #Create EVNT file
        Generate_tf.py --ecmEnergy=13000. --maxEvents=10000 --runNumber=999999 --firstEvent=1 --randomSeed=123456 --outputEVNTFile=EVNT.root --jobConfig=${jobOptions}

        cd ..
#    done
done
