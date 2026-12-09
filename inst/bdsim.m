function out = bdsim (arg = "")
  ## -*- texinfo -*-
  ## @deftypefn  {} {} bdsim ()
  ## @deftypefnx {} {} bdsim (@var{modelfile})
  ## @deftypefnx {} {@var{sim} =} bdsim ("engine")
  ## Launch the @code{bdedit} graphical block diagram editor (similar to typing
  ## @code{simulink} in MATLAB), or return a @code{BDSim} simulation engine instance.
  ## @end deftypefn

  py_bd = bdsim_bridge ("get");

  if (strcmpi (arg, "engine"))
    out = py_bd.BDSim ();
    return;
  endif

  ## Launch bdedit GUI asynchronously so Qt/PySide does not block Octave
  if (isempty (arg))
    cmd = "python3 -m bdsim.bdedit >/dev/null 2>&1 &";
  else
    if (! exist (arg, "file"))
      error ("bdsim:filenotfound", "Model file not found: %s", arg);
    endif
    cmd = sprintf ("python3 -m bdsim.bdedit \"%s\" >/dev/null 2>&1 &", arg);
  endif

  status = system (cmd);
  if (status != 0)
    error ("bdsim:guifailed", "Failed to launch bdedit. Ensure bdsim[editor] is installed.");
  endif

  if (nargout > 0)
    out = py_bd.BDSim ();
  endif
endfunction