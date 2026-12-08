import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 936..939
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_936 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_936 = true := by
  decide +kernel

theorem certs112_937 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_937 = true := by
  decide +kernel

theorem certs112_938 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_938 = true := by
  decide +kernel

theorem certs112_939 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_939 = true := by
  decide +kernel

end Collatz
