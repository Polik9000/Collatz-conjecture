import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1984..1987
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1984 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1984 = true := by
  decide +kernel

theorem certs114_1985 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1985 = true := by
  decide +kernel

theorem certs114_1986 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1986 = true := by
  decide +kernel

theorem certs114_1987 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1987 = true := by
  decide +kernel

end Collatz
