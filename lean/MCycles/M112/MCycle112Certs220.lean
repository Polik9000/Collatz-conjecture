import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 876..879
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_876 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_876 = true := by
  decide +kernel

theorem certs112_877 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_877 = true := by
  decide +kernel

theorem certs112_878 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_878 = true := by
  decide +kernel

theorem certs112_879 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_879 = true := by
  decide +kernel

end Collatz
