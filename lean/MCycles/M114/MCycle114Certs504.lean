import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2012..2015
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2012 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2012 = true := by
  decide +kernel

theorem certs114_2013 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2013 = true := by
  decide +kernel

theorem certs114_2014 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2014 = true := by
  decide +kernel

theorem certs114_2015 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2015 = true := by
  decide +kernel

end Collatz
