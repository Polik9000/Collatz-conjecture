import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 708..711
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_708 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_708 = true := by
  decide +kernel

theorem certs114_709 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_709 = true := by
  decide +kernel

theorem certs114_710 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_710 = true := by
  decide +kernel

theorem certs114_711 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_711 = true := by
  decide +kernel

end Collatz
