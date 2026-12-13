import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1320..1323
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1320 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1320 = true := by
  decide +kernel

theorem certs114_1321 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1321 = true := by
  decide +kernel

theorem certs114_1322 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1322 = true := by
  decide +kernel

theorem certs114_1323 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1323 = true := by
  decide +kernel

end Collatz
