import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 952..955
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_952 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_952 = true := by
  decide +kernel

theorem certs114_953 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_953 = true := by
  decide +kernel

theorem certs114_954 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_954 = true := by
  decide +kernel

theorem certs114_955 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_955 = true := by
  decide +kernel

end Collatz
