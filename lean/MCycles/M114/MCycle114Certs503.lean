import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2008..2011
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2008 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2008 = true := by
  decide +kernel

theorem certs114_2009 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2009 = true := by
  decide +kernel

theorem certs114_2010 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2010 = true := by
  decide +kernel

theorem certs114_2011 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2011 = true := by
  decide +kernel

end Collatz
