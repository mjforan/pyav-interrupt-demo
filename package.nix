{
  lib,
  python,
}:

python.pkgs.buildPythonApplication (finalAttrs: {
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

  build-system = with python.pkgs; [
    setuptools
    setuptools-scm
  ];

  dependencies = with python.pkgs; [
    pyside6
    av
  ];

  pythonImportsCheck = [
    "pyav_interrupt_demo"
  ];

  meta = {
    description = "Qt GUI application to demonstrate AVIOInterruptCB";
    license = lib.licenses.mit;
  };
})
