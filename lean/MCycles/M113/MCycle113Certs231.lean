import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 920..923
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_920 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_920 = true := by
  decide +kernel

theorem certs113_921 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_921 = true := by
  decide +kernel

theorem certs113_922 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_922 = true := by
  decide +kernel

theorem certs113_923 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_923 = true := by
  decide +kernel

end Collatz
