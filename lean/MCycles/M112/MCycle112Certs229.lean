import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 912..915
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_912 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_912 = true := by
  decide +kernel

theorem certs112_913 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_913 = true := by
  decide +kernel

theorem certs112_914 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_914 = true := by
  decide +kernel

theorem certs112_915 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_915 = true := by
  decide +kernel

end Collatz
