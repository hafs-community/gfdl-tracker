help([[
Load environment to compile TRACKER on Nimbus using Intel
]])

load("tbb/2023.1")
load("compiler-rt/2026.1.1")
load("umf/1.1.0")
load("tcm/1.5")
load("compiler/2026.1.1")
load("mpi/2021.18")

prepend_path("MODULEPATH", "/lfs-c1a/work/alexander_richert/stack/spack-stack/envs/nco-core-gcc-11.5.0/modules_flat/Core")
prepend_path("MODULEPATH", "/lfs-c1a/work/alexander_richert/stack/spack-stack/envs/nco-sci-oneapi-2026.1.0/modules_flat/Core")

cmake_ver=os.getenv("cmake_ver") or "3.31.11"
load(pathJoin("cmake", cmake_ver))


local ufs_modules = {
  {["jasper"]         = "4.2.8"},
  {["libjpeg"]        = "3.1.3"},
  {["bacio"]          = "2.4.1"},
  {["g2"]             = "3.5.1"},
  {["g2tmpl"]         = "1.17.0"},
  {["w3emc"]          = "2.13.0"},
  {["sigio"]          = "2.3.3"},
  {["zlib"]           = "1.3.2"},
  {["libpng"]         = "1.6.55"},
  {["hdf5"]           = "1.14.5"},
  {["netcdf-c"]       = "4.9.2"},
  {["netcdf-fortran"] = "4.6.1"},
}

for i = 1, #ufs_modules do
  for name, default_version in pairs(ufs_modules[i]) do
    local env_version_name = string.gsub(name, "-", "_") .. "_ver"
    load(pathJoin(name, os.getenv(env_version_name) or default_version))
  end
end

setenv("CMAKE_C_COMPILER", "mpiicx")
setenv("CMAKE_CXX_COMPILER", "mpiicpx")
setenv("CMAKE_Fortran_COMPILER", "mpiifx")
setenv("I_MPI_CC", "icx")
setenv("I_MPI_CXX", "icpx")
setenv("I_MPI_F90", "ifx")

setenv("CMAKE_Platform", "nimbus.intelllvm")

whatis("Description: TRACKER build environment")
whatis("Description: TRACKER build environment common libraries")
