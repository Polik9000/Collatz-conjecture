import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2860..2863
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2860 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2860 = true := by
  decide +kernel

theorem certs114_2861 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2861 = true := by
  decide +kernel

theorem certs114_2862 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2862 = true := by
  decide +kernel

theorem certs114_2863 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2863 = true := by
  decide +kernel

end Collatz
