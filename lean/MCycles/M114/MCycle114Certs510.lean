import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2036..2039
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2036 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2036 = true := by
  decide +kernel

theorem certs114_2037 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2037 = true := by
  decide +kernel

theorem certs114_2038 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2038 = true := by
  decide +kernel

theorem certs114_2039 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2039 = true := by
  decide +kernel

end Collatz
