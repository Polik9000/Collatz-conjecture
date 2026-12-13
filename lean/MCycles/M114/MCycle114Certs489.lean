import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1952..1955
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1952 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1952 = true := by
  decide +kernel

theorem certs114_1953 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1953 = true := by
  decide +kernel

theorem certs114_1954 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1954 = true := by
  decide +kernel

theorem certs114_1955 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1955 = true := by
  decide +kernel

end Collatz
