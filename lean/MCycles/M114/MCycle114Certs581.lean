import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2320..2323
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2320 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2320 = true := by
  decide +kernel

theorem certs114_2321 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2321 = true := by
  decide +kernel

theorem certs114_2322 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2322 = true := by
  decide +kernel

theorem certs114_2323 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2323 = true := by
  decide +kernel

end Collatz
