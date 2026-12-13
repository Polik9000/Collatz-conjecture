import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2952..2955
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2952 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2952 = true := by
  decide +kernel

theorem certs114_2953 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2953 = true := by
  decide +kernel

theorem certs114_2954 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2954 = true := by
  decide +kernel

theorem certs114_2955 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2955 = true := by
  decide +kernel

end Collatz
