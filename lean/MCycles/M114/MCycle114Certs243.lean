import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 968..971
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_968 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_968 = true := by
  decide +kernel

theorem certs114_969 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_969 = true := by
  decide +kernel

theorem certs114_970 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_970 = true := by
  decide +kernel

theorem certs114_971 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_971 = true := by
  decide +kernel

end Collatz
