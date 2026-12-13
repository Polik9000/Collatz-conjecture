import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 884..887
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_884 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_884 = true := by
  decide +kernel

theorem certs114_885 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_885 = true := by
  decide +kernel

theorem certs114_886 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_886 = true := by
  decide +kernel

theorem certs114_887 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_887 = true := by
  decide +kernel

end Collatz
