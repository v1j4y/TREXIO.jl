using TREXIO
using Test

@testset "TREXIO.jl" begin
    # Write your tests here.
    filename    = "../data/h2o-sto3g.h5"
    rc          = Int32[0];
    trexio_file = trexio_open(filename, 'r', @TREXIO_HDF5, rc)
    @assert rc[1] == @TREXIO_SUCCESS
    elec_num    = Int32[0];
    walk_num    = Int32[0];
    @assert trexio_read_electron_num(trexio_file, elec_num) == @TREXIO_SUCCESS
    @assert elec_num[1] == 10;
    @assert trexio_read_qmc_num(trexio_file, walk_num) == @TREXIO_SUCCESS
    @assert walk_num[1] == 100;
    elec_coord  = zeros(Float64,elec_num[1]*walk_num[1]*3);
    @assert trexio_read_qmc_point(trexio_file, elec_coord) == @TREXIO_SUCCESS
    @assert abs(elec_coord[6] + 0.94535523651) < 1E-10
end
