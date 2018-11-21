control="MadGraph_control_SingleVectorLQ_U1_DrellYan.py"
jobOptions='MC15.999999.MadGraphPythia8EvtGen_A14NNPDF23LO_LQU1_M1000_l1_0.py'
param='MadGraph_param_card_SingleVectorLQ_U1_DrellYan.py'

#Initialize work area
mkdir run
cd run
cp "../share/$control" "../share/$jobOptions" "../share/$param" ../run/.

#Setup for EVNT generation
setupATLAS
asetup 19.2.5.34.2,MCProd,here

#Create EVNT file
Generate_tf.py --ecmEnergy=13000. --maxEvents=5001 --runNumber=999999 --firstEvent=1 --randomSeed=123456 --outputEVNTFile=EVNT.root --jobConfig=${jobOptions}

cd ..
