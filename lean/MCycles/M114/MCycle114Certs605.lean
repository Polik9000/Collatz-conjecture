import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2416..2419
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2416 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2416 = true := by
  decide +kernel

theorem certs114_2417 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2417 = true := by
  decide +kernel

theorem certs114_2418 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2418 = true := by
  decide +kernel

theorem certs114_2419 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2419 = true := by
  decide +kernel

end Collatz
