#Copy output EVNT.root to MCVal area
cp run/EVNT.root source/MCVal/.

#Set up the validation step
cd source/MCVal
setupATLAS
asetup 20.7.3.4,AtlasDerivation,here

#Create DAOD_TRUTH0.TRUTH.root file from EVNT.root
Reco_tf.py --inputEVNTFile EVNT.root --outputDAODFile TRUTH.root --reductionConf TRUTH0

#Move DAOD_TRUTH0.TRUTH.root to where MCVal wants it
mv DAOD_TRUTH0.TRUTH.root ../.

#Run validation
source Setup.sh
./Run.sh
