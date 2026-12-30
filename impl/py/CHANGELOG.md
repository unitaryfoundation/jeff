# Changelog

## [0.2.0](https://github.com/unitaryfoundation/jeff/compare/jeff-format-py-v0.1.1...jeff-format-py-v0.2.0) (2026-12-30)


### ⚠ BREAKING CHANGES

* **py:** Upgrade to Python 3.11 or later before installing this release of `jeff-format`.

### Bug Fixes

* **py:** read the subkind of an op group that has no union ([#112](https://github.com/unitaryfoundation/jeff/issues/112)) ([5eed007](https://github.com/unitaryfoundation/jeff/commit/5eed0076d2fd8645546e1fbc3aaeccaebb5973a8))
* **py:** return 0 params for the well-known swap gate ([#145](https://github.com/unitaryfoundation/jeff/issues/145)) ([3e10e27](https://github.com/unitaryfoundation/jeff/commit/3e10e275e04bcc50d9c56fac458b1d25d04634a3))
* **py:** return no default region for a switch read without one ([#128](https://github.com/unitaryfoundation/jeff/issues/128)) ([7485316](https://github.com/unitaryfoundation/jeff/commit/74853169b5510c363ae5542f149a60cfb96cb8ee))
* **py:** write modules that contain a function declaration ([#127](https://github.com/unitaryfoundation/jeff/issues/127)) ([3e6c30a](https://github.com/unitaryfoundation/jeff/commit/3e6c30a8d8a4fa415f50cd13cb138c5e12077bc0))


### Performance Improvements

* **py:** Reuse encoded module builder for serialization ([#191](https://github.com/unitaryfoundation/jeff/issues/191)) ([5766d6d](https://github.com/unitaryfoundation/jeff/commit/5766d6d1295f48edcab695acbaf4ad79b1e57864))


### Documentation

* fix broken links in the READMEs and development guide ([#123](https://github.com/unitaryfoundation/jeff/issues/123)) ([0b5e84e](https://github.com/unitaryfoundation/jeff/commit/0b5e84ec756dd06554ad7c7e6702cd3d10490263))


### Miscellaneous Chores

* **py:** Drop support for Python 3.10 ([#189](https://github.com/unitaryfoundation/jeff/issues/189)) ([0f7408a](https://github.com/unitaryfoundation/jeff/commit/0f7408af37b4be6281821fc41ec60a18b01d9c48))

## [0.1.1](https://github.com/unitaryfoundation/jeff/compare/jeff-format-py-v0.1.0...jeff-format-py-v0.1.1) (2026-09-11)


### Features

* Add more arithmetic operations ([#101](https://github.com/unitaryfoundation/jeff/issues/101)) ([3bf34d2](https://github.com/unitaryfoundation/jeff/commit/3bf34d222f250f5cdcdf13510cab4b4740c0c1a3))

## [0.1.0](https://github.com/unitaryfoundation/jeff/compare/jeff-v0.1.0...jeff-format-py-v0.1.0) (2026-08-17)


### ⚠ BREAKING CHANGES

* Fix linearity of while operation ([#72](https://github.com/unitaryfoundation/jeff/issues/72))
* Add size information to `qureg`, `intArray`, and `floatArray` types ([#52](https://github.com/unitaryfoundation/jeff/issues/52))
* Fix order of inputs to `insertIndex` and `insertSlice` ([#50](https://github.com/unitaryfoundation/jeff/issues/50))

### Features

* Add size information to `qureg`, `intArray`, and `floatArray` types ([#52](https://github.com/unitaryfoundation/jeff/issues/52)) ([d4b01fa](https://github.com/unitaryfoundation/jeff/commit/d4b01fabc8948ac482c80f176a7b7614407ff601)), closes [#46](https://github.com/unitaryfoundation/jeff/issues/46)
* Don't print an id for orphan values ([#26](https://github.com/unitaryfoundation/jeff/issues/26)) ([179c364](https://github.com/unitaryfoundation/jeff/commit/179c36476f2b266514c26de1fbb16c1de872e48c))
* Semver versioning for the jeff format ([#41](https://github.com/unitaryfoundation/jeff/issues/41)) ([8325950](https://github.com/unitaryfoundation/jeff/commit/8325950de09dd89cb2fd3ee0744d260f1fb3fa49))


### Bug Fixes

* Fix linearity of while operation ([#72](https://github.com/unitaryfoundation/jeff/issues/72)) ([9e15d25](https://github.com/unitaryfoundation/jeff/commit/9e15d25ddfab27a8f2bd6b21a86d069f9a39d660)), closes [#4](https://github.com/unitaryfoundation/jeff/issues/4)
* Fix order of inputs to `insertIndex` and `insertSlice` ([#50](https://github.com/unitaryfoundation/jeff/issues/50)) ([15a32f4](https://github.com/unitaryfoundation/jeff/commit/15a32f4ad8611f457f7dac7420ea32154f7e202d)), closes [#42](https://github.com/unitaryfoundation/jeff/issues/42)
* Fix Python type helpers ([#54](https://github.com/unitaryfoundation/jeff/issues/54)) ([1aa4f47](https://github.com/unitaryfoundation/jeff/commit/1aa4f474ec6ab2b2e9e50eb43499d8d33815f5fb))
* Re-enable schema load in py library ([#22](https://github.com/unitaryfoundation/jeff/issues/22)) ([4d3cd9c](https://github.com/unitaryfoundation/jeff/commit/4d3cd9ca56d2b8d9cc0781e7bca226e5acd6d9e8))
