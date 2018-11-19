user='edreyer'
control='MadGraph_control_SingleVectorLQ_U1_DrellYan.py'
param='MadGraph_param_card_SingleVectorLQ_U1_DrellYan.py'

#Setup for EVNT generation
setupATLAS
asetup 19.2.5.34.2,MCProd,here
mkdir build source run

#Checkout MCVal package
#cd source
#svn co svn+ssh://${user}@svn.cern.ch/reps/atlasphys-exo/Physics/Exotic/LPX/DiLepton/Run2/Code/Other/MCVal MCVal
#cd ..

#Initialize work area
cp "share/$control" "share/$param" run/.

#Create EVNT file
cd run
Generate_tf.py --ecmEnergy=13000. --maxEvents=5001 --runNumber=999999 --firstEvent=1 --randomSeed=123456 --outputEVNTFile=EVNT.root --jobConfig=${control}

#Copy output EVNT.root to MCVal area
cp EVNT.root ../source/MCVal

#Go set up the validation step
cd ../source/MCVal
asetup 20.7.3.4,AtlasDerivation,here

#Create DAOD_TRUTH0.TRUTH.root file from EVNT.root
Reco_tf.py --inputEVNTFile EVNT.root --outputDAODFile TRUTH.root --reductionConf TRUTH0

#Move DAOD_TRUTH0.TRUTH.root to where MCVal wants it
mv DAOD_TRUTH0.TRUTH.root ../.

#Run validation
source Setup.sh
./Run.sh
