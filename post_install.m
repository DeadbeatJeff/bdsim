function post_install (desc)
  printf ("bdsim %s installed for GNU Octave.\n", desc.version);
  printf ("Ensure Python dependencies are installed (`pip install bdsim[editor]`) or activate your .venv before running `bdsim`.\n");
endfunction