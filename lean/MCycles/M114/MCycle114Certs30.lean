import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 116..119
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_116 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_116 = true := by
  decide +kernel

theorem certs114_117 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_117 = true := by
  decide +kernel

theorem certs114_118 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_118 = true := by
  decide +kernel

theorem certs114_119 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_119 = true := by
  decide +kernel

end Collatz
