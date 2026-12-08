import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 708..711
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_708 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_708 = true := by
  decide +kernel

theorem certs112_709 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_709 = true := by
  decide +kernel

theorem certs112_710 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_710 = true := by
  decide +kernel

theorem certs112_711 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_711 = true := by
  decide +kernel

end Collatz
