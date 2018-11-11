user='edreyer'

setupATLAS
asetup 19.2.5.34.2,MCProd,here
mkdir build source run

cd source
svn co svn+ssh://${user}@svn.cern.ch/reps/atlasphys-exo/Physics/Exotic/LPX/DiLepton/Run2/Code/Other/MCVal MCVal
cd ..
