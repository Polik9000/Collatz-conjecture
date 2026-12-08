import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 836..839
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_836 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_836 = true := by
  decide +kernel

theorem certs112_837 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_837 = true := by
  decide +kernel

theorem certs112_838 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_838 = true := by
  decide +kernel

theorem certs112_839 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_839 = true := by
  decide +kernel

end Collatz
