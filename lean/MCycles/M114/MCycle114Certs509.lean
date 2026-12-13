import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2032..2035
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2032 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2032 = true := by
  decide +kernel

theorem certs114_2033 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2033 = true := by
  decide +kernel

theorem certs114_2034 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2034 = true := by
  decide +kernel

theorem certs114_2035 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2035 = true := by
  decide +kernel

end Collatz
