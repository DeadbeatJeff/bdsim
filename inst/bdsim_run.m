function res = bdsim_run (model, T = 5.0, dt = [])
  ## -*- texinfo -*-
  ## @deftypefn {} {@var{res} =} bdsim_run (@var{model}, @var{T}, @var{dt})
  ## Run a @code{bdsim} model (.bd JSON file or Python BlockDiagram object) for
  ## duration @var{T} seconds and return results as a native Octave struct.
  ## @end deftypefn

  py_bd = bdsim_bridge ("get");
  sim = py_bd.BDSim ();

  if (ischar (model))
    if (! exist (model, "file"))
      error ("bdsim_run:filenotfound", "Model file not found: %s", model);
    endif
    bd = sim.load (model);
  else
    bd = model;
  endif

  bd.compile ();

  if (isempty (dt))
    py_out = sim.run (bd, pyargs ("T", T));
  else
    py_out = sim.run (bd, pyargs ("T", T, "dt", dt));
  endif

  ## Convert NumPy arrays to native Octave matrices
  res = struct ();
  res.t = double (py_out.t);
  res.x = double (py_out.x);
  if (py.hasattr (py_out, "y") && ! isa (py_out.y, "py.NoneType"))
    res.y = double (py_out.y);
  endif
  if (py.hasattr (py_out, "ynames"))
    res.ynames = cell (py_out.ynames);
  endif
endfunction