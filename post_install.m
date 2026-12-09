function post_install (desc)
  ## Optional: install Python package into current Python environment
  ## Assumes `python3` on PATH is the same interpreter used by `pythonic`
  src_root = pwd ();
  if (exist (fullfile (src_root, "pyproject.toml"), "file"))
    [status, out] = system ("python3 -m pip install --no-build-isolation --no-deps .");
    if (status != 0)
      warning ("bdsim:post_install", ...
               "Could not auto-pip-install bdsim Python backend:\n%s\nInstall manually in your venv.", out);
    endif
  endif
endfunction