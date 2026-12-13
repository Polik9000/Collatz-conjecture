import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 912..915
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_912 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_912 = true := by
  decide +kernel

theorem certs114_913 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_913 = true := by
  decide +kernel

theorem certs114_914 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_914 = true := by
  decide +kernel

theorem certs114_915 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_915 = true := by
  decide +kernel

end Collatz
