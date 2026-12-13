import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2016..2019
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2016 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2016 = true := by
  decide +kernel

theorem certs114_2017 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2017 = true := by
  decide +kernel

theorem certs114_2018 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2018 = true := by
  decide +kernel

theorem certs114_2019 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2019 = true := by
  decide +kernel

end Collatz
