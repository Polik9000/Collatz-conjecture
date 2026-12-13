import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2708..2711
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2708 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2708 = true := by
  decide +kernel

theorem certs114_2709 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2709 = true := by
  decide +kernel

theorem certs114_2710 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2710 = true := by
  decide +kernel

theorem certs114_2711 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2711 = true := by
  decide +kernel

end Collatz
