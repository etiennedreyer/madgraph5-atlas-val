#include <vector>

// ROOT include(s):
#include <TChain.h>
#include <TString.h>
#include <TError.h>
#include <TH1D.h>
#include <TNtupleD.h>
#include <TFile.h>

// xAOD include(s):
#include "xAODRootAccess/Init.h"
#include "xAODRootAccess/TEvent.h"
#include "xAODRootAccess/tools/ReturnCheck.h"
#include "xAODRootAccess/tools/Message.h"

// EDM include(s):
#include "xAODEgamma/ElectronContainer.h"
#include "xAODTruth/TruthParticleContainer.h"
#include "xAODTruth/TruthEventContainer.h"
#include "xAODTruth/TruthParticle.h"

using namespace std;

int main(int argc, char* argv[])
//int main()
{

   // The application's name:
   static const char* APP_NAME = "MC15Validation";

   // Initialise the environment for xAOD reading:
   RETURN_CHECK( APP_NAME, xAOD::Init( APP_NAME ) );

   TString file = argc == 2 ? string(argv[1]) : "DAOD_TRUTH0.TRUTH.root";

   // Create a TChain with the input file(s):
   TChain chain( "CollectionTree" );
   chain.Add( TString(file) );

   // Create a TEvent object with this TChain as input:
   //xAOD::TEvent event;
   xAOD::TEvent event( xAOD::TEvent::kBranchAccess );
   RETURN_CHECK( APP_NAME, event.readFrom( &chain ) );

   TH1D *h_TruthVMass = new TH1D("h_TruthVMass","h_TruthVMass",2000,0,6000);
   TH1D *h_TruthVpT = new TH1D("h_TruthVpT","h_TruthVpT",2000,-1,5000);
   TH1D *h_TruthVeta = new TH1D("h_TruthVeta","h_TruthVeta",200,-5,5);
   TH1D *h_TruthVphi = new TH1D("h_TruthVphi","h_TruthVphi",200,-3.15,3.15);
   TH1I *h_Truthl1Mass = new TH1I("h_Truthl1Mass","h_Truthl1Mass",30,-15,15);
   TH1D *h_Truthl1pT = new TH1D("h_Truthl1pT","h_Truthl1pT",2000,0,5000);
   TH1D *h_Truthl1eta = new TH1D("h_Truthl1eta","h_Truthl1eta",200,-5,5);
   TH1D *h_Truthl1phi = new TH1D("h_Truthl1phi","h_Truthl1phi",200,-3.15,3.15);
   TH1I *h_Truthl2Mass = new TH1I("h_Truthl2Mass","h_Truthl2Mass",30,-15,15);
   TH1D *h_Truthl2pT = new TH1D("h_Truthl2pT","h_Truthl2pT",2000,0,5000);
   TH1D *h_Truthl2eta = new TH1D("h_Truthl2eta","h_Truthl2eta",200,-5,5);
   TH1D *h_Truthl2phi = new TH1D("h_Truthl2phi","h_Truthl2phi",200,-3.15,3.15);
   TH1D *h_detajj = new TH1D("h_detajj","h_detajj",200,-10,10);
   TH1D *h_mjj = new TH1D("h_mjj","h_mjj",200,0,10000);
   TNtupleD* events = new TNtupleD("events","events","n_l1:pdgid_l1:e_l1:px_l1:py_l1:pz_l1:pt_l1:eta_l1:phi_l1:n_l2:pdgid_l2:e_l2:px_l2:py_l2:pz_l2:pt_l2:eta_l2:phi_l2:m_ll");

   Double_t GeV = 0.001;


      Double_t n_l1=0, pdgid_l1=0, e_l1=0, px_l1=0, py_l1=0, pz_l1=0, pt_l1=0, eta_l1=0, phi_l1=0;
      Double_t n_l2=0, pdgid_l2=0, e_l2=0, px_l2=0, py_l2=0, pz_l2=0, pt_l2=0, eta_l2=0, phi_l2=0;
      Double_t m_ll=0;

   // Loop over the input file(s):
   const ::Long64_t entries = event.getEntries();
   for( ::Long64_t entry = 0; entry < entries; ++entry ) {

      // Load the event:
      if( event.getEntry( entry ) < 0 ) {
         Error( APP_NAME, XAOD_MESSAGE( "Failed to load entry %i" ),
                static_cast< int >( entry ) );
         return 1;
      }

      // Load the truth particles from it:
      const xAOD::TruthParticleContainer* mc_particle = 0;
      RETURN_CHECK( APP_NAME, event.retrieve( mc_particle, "TruthParticles" ) );
      if (entry%1000 == 0) Info( APP_NAME, "Event Number: %i", static_cast< int >( entry ));

      n_l1=0; pdgid_l1=-999; e_l1=-999; px_l1=-999; py_l1=-999; pz_l1=-999; pt_l1=-999; eta_l1=-999; phi_l1=-999;
      n_l2=0; pdgid_l2=-999; e_l2=-999; px_l2=-999; py_l2=-999; pz_l2=-999; pt_l2=-999; eta_l2=-999; phi_l2=-999;
      m_ll=-999;

//      std::cout << "EVENT " << entry << std::endl;

      for(auto truth = mc_particle->begin(); truth!=mc_particle->end(); ++truth) {
	
	Int_t PDG_ID = (*truth)->pdgId();
	Int_t Status = (*truth)->status();
        bool isMuon = PDG_ID==13 && Status==23;
        bool isAntiMuon = PDG_ID==-13 && Status==23;
        bool isElectron = PDG_ID==11 && Status==23;
        bool isAntiElectron = PDG_ID==-11 && Status==23;

        if(isMuon or isElectron)
        {
            n_l1++;
            pdgid_l1=PDG_ID;
            e_l1=(*truth)->e()*GeV;
            px_l1=(*truth)->px()*GeV;
            py_l1=(*truth)->py()*GeV;
            pz_l1=(*truth)->pz()*GeV,
            pt_l1=(*truth)->pt()*GeV;
            eta_l1=(*truth)->eta();
            phi_l1=(*truth)->phi();
        }
        else if(isAntiMuon or isAntiElectron)
        {
            n_l2++;
            pdgid_l2=PDG_ID;
            e_l2=(*truth)->e()*GeV;
            px_l2=(*truth)->px()*GeV;
            py_l2=(*truth)->py()*GeV;
            pz_l2=(*truth)->pz()*GeV,
            pt_l2=(*truth)->pt()*GeV;
            eta_l2=(*truth)->eta();
            phi_l2=(*truth)->phi();
        }

        /*    
        if ((abs(PDG_ID)==11||abs(PDG_ID)==13)&&((*truth)->parent()->pdgId()==9000002)&&((*truth)->parent()->nChildren()==2)) {
	 if (eta1e==0) { 
            eta1e=(*truth)->eta();
            h_Truthl1Mass->Fill((*truth)->pdgId());
            h_Truthl1pT->Fill((*truth)->pt()*GeV);
            h_Truthl1eta->Fill((*truth)->eta());
            h_Truthl1phi->Fill((*truth)->phi());
         } else {
	   if (eta2e==0) {
            eta2e=(*truth)->eta();
            h_Truthl2Mass->Fill((*truth)->pdgId());
            h_Truthl2pT->Fill((*truth)->pt()*GeV);
            h_Truthl2eta->Fill((*truth)->eta());
            h_Truthl2phi->Fill((*truth)->phi());
           } else {
		std::cout << "More than two daughters " << (*truth)->nChildren() << " " << (*truth)->nParents() << std::endl;
           }
         }
        }

	if ( (PDG_ID == 9000002) && abs(Status) == 62){
	  Truth_V_Mass = (((*truth)->p4()).M())*GeV;
	  h_TruthVMass->Fill(Truth_V_Mass);
	  h_TruthVpT->Fill((((*truth)->p4()).Perp())*GeV);
	  h_TruthVeta->Fill((((*truth)->p4()).Eta()));
	  h_TruthVphi->Fill((((*truth)->p4()).Phi()));	  

	}

// a new block for vfb quarks

        if ((PDG_ID == 9000002)&&((*truth)->nParents()==2)&&((*truth)->parent(0)->nChildren()==3)&&eta1==0) { 
           eta1=0, eta2=0, phi1=0, phi2=0, pt1=0, pt2=0;
           if ((*truth)->parent(0)->child(1)->pdgId()!=9000002) {
              eta1=(*truth)->parent(0)->child(1)->eta();
              phi1=(*truth)->parent(0)->child(1)->phi();
              pt1=(*truth)->parent(0)->child(1)->pt()*GeV;  
	   }    
           if ((*truth)->parent(0)->child(1)->pdgId()!=9000002) {
              eta2=(*truth)->parent(0)->child(2)->eta();
              phi2=(*truth)->parent(0)->child(2)->phi();
              pt2=(*truth)->parent(0)->child(2)->pt()*GeV;  
	   }    	
           if (eta1*eta2*phi1*phi2*pt1*pt2==0) std::cout << " Problem with quarks! "  << std::endl;
           else {
              h_detajj->Fill(eta1-eta2);  
              h_mjj->Fill(sqrt(fabs(2*pt1*pt2*(cosh(eta1-eta2)-cos(phi1-phi2))))); 
           }
        }
        */

      }

   m_ll=sqrt(fabs(2*pt_l1*pt_l2*(cosh(eta_l1-eta_l2)-cos(phi_l1-phi_l2))));

   vector<double> fill{n_l1,pdgid_l1,e_l1,px_l1,py_l1,pz_l1,pt_l1,eta_l1,phi_l1,n_l2,pdgid_l2,e_l2,px_l2,py_l2,pz_l2,pt_l2,eta_l2,phi_l2,m_ll};

   events->Fill(&fill[0]);

   //if (eta1e*eta2e==0) std::cout << " Problem with leptons! "  << std::endl; 
   //else std::cout << " Got 2 leptons "  << std::endl;

   }

   TFile *savefile = new TFile("events.root","RECREATE");

   events->Write();
/*
   h_TruthVMass->Write(); 
   h_TruthVpT->Write(); 
   h_TruthVeta->Write(); 
   h_TruthVphi->Write(); 

   h_Truthl1Mass->Write();
   h_Truthl1pT->Write();
   h_Truthl1eta->Write();
   h_Truthl1phi->Write();

   h_Truthl2Mass->Write();
   h_Truthl2pT->Write();
   h_Truthl2eta->Write();
   h_Truthl2phi->Write();

   h_detajj->Write();
   h_mjj->Write();
*/     
   savefile->Close();

   // Return gracefully:
   return 0;
}
   
