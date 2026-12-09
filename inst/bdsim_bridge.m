function py_bdsim = bdsim_bridge (action = "get", repo_path = "")
  persistent mod_cache;

  if (strcmp (action, "init"))
    if (exist ("pyexec", "file") != 2 && exist ("pyexec", "builtin") != 5)
      try
        pkg load pythonic;
      catch
        error ("bdsim:nopythonic", ...
               "GNU Octave 'pythonic' package is required. Install via: pkg install -forge pythonic");
      end_try_catch
    endif

    pyexec ("import sys");
    if (! isempty (repo_path))
      cmd = sprintf ("sys.path.insert(0, r'%s') if r'%s' not in sys.path else None", ...
                     repo_path, repo_path);
      pyexec (cmd);
    endif

    mod_cache = pyimport ("bdsim");
    py_bdsim = mod_cache;
    return;
  endif

  if (isempty (mod_cache))
    mod_cache = bdsim_bridge ("init", repo_path);
  endif
  py_bdsim = mod_cache;
endfunction