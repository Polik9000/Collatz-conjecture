import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 732..735
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_732 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_732 = true := by
  decide +kernel

theorem certs114_733 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_733 = true := by
  decide +kernel

theorem certs114_734 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_734 = true := by
  decide +kernel

theorem certs114_735 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_735 = true := by
  decide +kernel

end Collatz
