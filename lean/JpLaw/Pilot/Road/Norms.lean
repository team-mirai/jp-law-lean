import JpLaw.Pilot.Kernel
import JpLaw.Pilot.Road.Trees
import JpLaw.Pilot.Road.Text
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace JpLaw.Pilot.Road
open JpLaw JpLaw.Pilot

def norms_0 : List Norm := [
  ]
theorem norms_0_ok : norms_0.all (Norm.check units) = true := by decide +kernel
def norms : List Norm := norms_0
end JpLaw.Pilot.Road