import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2020..2023
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2020 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2020 = true := by
  decide +kernel

theorem certs114_2021 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2021 = true := by
  decide +kernel

theorem certs114_2022 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2022 = true := by
  decide +kernel

theorem certs114_2023 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2023 = true := by
  decide +kernel

end Collatz
