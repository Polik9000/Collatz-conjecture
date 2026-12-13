import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2044..2047
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2044 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2044 = true := by
  decide +kernel

theorem certs114_2045 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2045 = true := by
  decide +kernel

theorem certs114_2046 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2046 = true := by
  decide +kernel

theorem certs114_2047 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2047 = true := by
  decide +kernel

end Collatz
