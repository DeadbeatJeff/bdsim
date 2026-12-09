function [py_bin, src_dir] = bdsim_bridge (action = "get", repo_path = "")
  persistent cached_py cached_src;

  if (strcmp (action, "init") && ! isempty (repo_path))
    cached_src = repo_path;
  endif

  if (isempty (cached_py))
    dev_venv = fullfile (getenv ("HOME"), "Documents", "GitHub", "Code", "python", "bdsim", ".venv", "bin", "python");
    if (exist (dev_venv, "file"))
      cached_py = dev_venv;
    else
      cached_py = "python3";
    endif
  endif

  if (isempty (cached_src))
    dev_src = fullfile (getenv ("HOME"), "Documents", "GitHub", "Code", "python", "bdsim", "src");
    if (exist (dev_src, "dir"))
      cached_src = dev_src;
    else
      cached_src = "";
    endif
  endif

  py_bin = cached_py;
  src_dir = cached_src;
endfunction