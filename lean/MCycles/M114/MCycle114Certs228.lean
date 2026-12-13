import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 908..911
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_908 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_908 = true := by
  decide +kernel

theorem certs114_909 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_909 = true := by
  decide +kernel

theorem certs114_910 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_910 = true := by
  decide +kernel

theorem certs114_911 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_911 = true := by
  decide +kernel

end Collatz
