import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 796..799
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_796 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_796 = true := by
  decide +kernel

theorem certs112_797 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_797 = true := by
  decide +kernel

theorem certs112_798 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_798 = true := by
  decide +kernel

theorem certs112_799 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_799 = true := by
  decide +kernel

end Collatz
