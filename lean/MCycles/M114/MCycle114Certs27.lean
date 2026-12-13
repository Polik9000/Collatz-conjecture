import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 104..107
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_104 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_104 = true := by
  decide +kernel

theorem certs114_105 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_105 = true := by
  decide +kernel

theorem certs114_106 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_106 = true := by
  decide +kernel

theorem certs114_107 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_107 = true := by
  decide +kernel

end Collatz
