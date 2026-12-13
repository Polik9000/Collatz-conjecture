import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 188..191
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_188 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_188 = true := by
  decide +kernel

theorem certs114_189 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_189 = true := by
  decide +kernel

theorem certs114_190 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_190 = true := by
  decide +kernel

theorem certs114_191 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_191 = true := by
  decide +kernel

end Collatz
