import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1708..1711
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1708 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1708 = true := by
  decide +kernel

theorem certs114_1709 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1709 = true := by
  decide +kernel

theorem certs114_1710 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1710 = true := by
  decide +kernel

theorem certs114_1711 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1711 = true := by
  decide +kernel

end Collatz
