import sys

name = sys.argv[1]

massDM       = "10000"
massMediator = "2000"
gVector_DM   = "0"
gAxial_DM    = "1"
gAxial_el    = "0.02"
gAxial_mu    = "0."
gVector_el   = "0."
gVector_mu   = "0."

f=open(name,"w+")
f.write("MXd =   %s #DM mass\n"                          % massDM)
f.write("MY1 =   %s #mediator mass\n"                 % massMediator)
f.write("gVXd = %s #vector coupling to DM\n"             % gVector_DM)
f.write("gAXd = %s #axial coupling to DM\n"              % gAxial_DM)
f.write("gAl11 = %s  #axial couplings to electrons\n"  % gAxial_el)
f.write("gAl22 = %s    #axial couplings to muons\n"      % gAxial_mu)
f.write("gVl11 = %s    #vector couplings to electrons\n" % gVector_el)
f.write("gVl22 = %s    #vector couplings to muons\n"     % gVector_mu)
f.write("# include(\"MC15JobOptions/MadGraphControl_MGPy8EG_N30LO_A14N23LO_dmA_ll.py\")\n")
f.write("# locally, while not in release:\n")
f.write("import os\n")
f.write("include(\"MadGraphControl_MGPy8EG_N30LO_A14N23LO_dmA_ll.py\")\n")
f.close()
