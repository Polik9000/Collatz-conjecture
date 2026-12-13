import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 784..787
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_784 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_784 = true := by
  decide +kernel

theorem certs114_785 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_785 = true := by
  decide +kernel

theorem certs114_786 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_786 = true := by
  decide +kernel

theorem certs114_787 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_787 = true := by
  decide +kernel

end Collatz
