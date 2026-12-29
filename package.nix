{
  lib,
  buildPythonPackage,
  setuptools,
  setuptools-scm,
  pyside6,
}:

buildPythonPackage (finalAttrs: {
  pname = "pyav-interrupt-demo";
  version = "0.0.0";
  pyproject = true;

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      ./pyav_interrupt_demo
      ./pyproject.toml
    ];
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    pyside6
  ];

  pythonImportsCheck = [
    "pyav_interrupt_demo"
  ];

  meta = {
    description = "Qt GUI application to demonstrate AVIOInterruptCB";
    license = lib.licenses.mit;
  };
})
