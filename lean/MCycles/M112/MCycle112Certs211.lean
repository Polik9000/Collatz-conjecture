import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 840..843
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_840 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_840 = true := by
  decide +kernel

theorem certs112_841 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_841 = true := by
  decide +kernel

theorem certs112_842 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_842 = true := by
  decide +kernel

theorem certs112_843 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_843 = true := by
  decide +kernel

end Collatz
