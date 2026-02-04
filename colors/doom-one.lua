-- Reload the module to apply changes during development
package.loaded["doom-one"] = nil
package.loaded["doom-one.config"] = nil
package.loaded["doom-one.colors"] = nil
package.loaded["doom-one.theme"] = nil

require("doom-one").load()
