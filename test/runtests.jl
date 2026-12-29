using DeepMDPython
using Test
using PythonCall

@testset "DeepMDPython" begin
    @testset "Managed Python environment" begin
        @test pyconvert(String, DeepMDPython.deepmd.__version__) != ""
        @test pyhasattr(DeepMDPython.dpdata, "LabeledSystem")
        @test pyhasattr(pyimport("tensorflow"), "Graph")
        @test pyhasattr(pyimport("ase.io"), "read")
        @test pyhasattr(DeepMDPython.DeepPotPy, "eval")
    end

    include("helpers.jl")
    include("atomsbase.jl")
    include("splitting.jl")
    include("potential.jl")
    include("qe.jl")
    include("calculator.jl")
end
