import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2084..2087
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2084 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2084 = true := by
  decide +kernel

theorem certs114_2085 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2085 = true := by
  decide +kernel

theorem certs114_2086 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2086 = true := by
  decide +kernel

theorem certs114_2087 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2087 = true := by
  decide +kernel

end Collatz
