import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 916..919
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_916 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_916 = true := by
  decide +kernel

theorem certs112_917 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_917 = true := by
  decide +kernel

theorem certs112_918 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_918 = true := by
  decide +kernel

theorem certs112_919 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_919 = true := by
  decide +kernel

end Collatz
