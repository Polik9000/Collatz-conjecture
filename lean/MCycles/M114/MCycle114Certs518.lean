import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2068..2071
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2068 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2068 = true := by
  decide +kernel

theorem certs114_2069 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2069 = true := by
  decide +kernel

theorem certs114_2070 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2070 = true := by
  decide +kernel

theorem certs114_2071 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2071 = true := by
  decide +kernel

end Collatz
