import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 724..727
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_724 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_724 = true := by
  decide +kernel

theorem certs114_725 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_725 = true := by
  decide +kernel

theorem certs114_726 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_726 = true := by
  decide +kernel

theorem certs114_727 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_727 = true := by
  decide +kernel

end Collatz
