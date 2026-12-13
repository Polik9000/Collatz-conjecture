import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2096..2099
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2096 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2096 = true := by
  decide +kernel

theorem certs114_2097 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2097 = true := by
  decide +kernel

theorem certs114_2098 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2098 = true := by
  decide +kernel

theorem certs114_2099 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2099 = true := by
  decide +kernel

end Collatz
