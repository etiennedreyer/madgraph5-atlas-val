control='MadGraph_control_SingleVectorLQ_U1_DrellYan.py'
param='MadGraph_param_card_SingleVectorLQ_U1_DrellYan.py'

cp "share/$control" "share/$param" run/.
cd run
Generate_tf.py --ecmEnergy=13000. --maxEvents=500 --runNumber=999999 --firstEvent=1 --randomSeed=123456 --outputEVNTFile=EVNT.root --jobConfig=${control}
