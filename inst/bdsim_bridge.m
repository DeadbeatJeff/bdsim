function [py_bin, src_dir] = bdsim_bridge (action = "get", repo_path = "")
  persistent cached_py cached_src;

  if (strcmp (action, "init") && ! isempty (repo_path))
    cached_src = repo_path;
  endif

  if (isempty (cached_src))
    pkg_dir = fileparts (fileparts (mfilename ("fullpath")));
    bundled_src = fullfile (pkg_dir, "src");
    if (exist (bundled_src, "dir"))
      cached_src = bundled_src;
    else
      cached_src = "";
    endif
  endif

  if (isempty (cached_py))
    candidates = { ...
      fullfile(pwd(), ".venv", "bin", "python"), ...
      fullfile(fileparts(cached_src), ".venv", "bin", "python"), ...
      fullfile(getenv("HOME"), "Documents", "GitHub", "Code", "python", "bdsim", ".venv", "bin", "python") ...
    };
    cached_py = "python3";
    for i = 1:numel (candidates)
      if (! isempty (candidates{i}) && exist (candidates{i}, "file"))
        cached_py = candidates{i};
        break;
      endif
    endfor
  endif

  py_bin = cached_py;
  src_dir = cached_src;
endfunction