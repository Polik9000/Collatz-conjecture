import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 860..863
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_860 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_860 = true := by
  decide +kernel

theorem certs114_861 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_861 = true := by
  decide +kernel

theorem certs114_862 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_862 = true := by
  decide +kernel

theorem certs114_863 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_863 = true := by
  decide +kernel

end Collatz
