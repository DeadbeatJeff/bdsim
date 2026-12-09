function bdsim (arg = "")
  ## -*- texinfo -*-
  ## @deftypefn  {} {} bdsim ()
  ## @deftypefnx {} {} bdsim (@var{modelfile})
  ## Launch the @code{bdedit} graphical block diagram editor (similar to typing
  ## @code{simulink} in MATLAB).
  ## @end deftypefn

  [py_bin, src_dir] = bdsim_bridge ("get");
  venv_bin_dir = fileparts (py_bin);
  bdedit_exe = fullfile (venv_bin_dir, "bdedit");

  if (exist (bdedit_exe, "file"))
    launcher = sprintf ("\"%s\"", bdedit_exe);
  elseif (! isempty (src_dir))
    launcher = sprintf ("PYTHONPATH=\"%s\" \"%s\" -m bdedit.bdedit", src_dir, py_bin);
  else
    launcher = sprintf ("\"%s\" -m bdedit.bdedit", py_bin);
  endif

  if (isempty (arg))
    cmd = sprintf ("%s &", launcher);
  else
    if (! exist (arg, "file"))
      error ("bdsim:filenotfound", "Model file not found: %s", arg);
    endif
    cmd = sprintf ("%s \"%s\" &", launcher, arg);
  endif

  system (cmd);
endfunction