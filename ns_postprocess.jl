# ns_postprocess.jl
#
# Post-processing for the von Karman vortex street run: Strouhal-number
# extraction from the lift-coefficient time history, a sanity check
# against literature reference figures, and diagnostic plots (force
# history, lift spectrum, a vorticity snapshot). Like ns_driver.jl, this
# file is exempt from skill-jade's kernel style -- it's pre/post-
# processing, uses ordinary Julia (broadcasting, external plotting/FFT
# packages), and defines no custom struct types; every function takes and
# returns plain arrays/scalars/tuples.
#
# Consumes run_von_karman's return values (t_hist, cd_hist, cl_hist) and
# its HDF5 snapshot file directly -- it does not need ns_driver.jl's or
# ns_kernels.jl's skill-jade kernels, only the output schema
# init_output_file!/append_snapshot! wrote (/points, /cell_to_vertex,
# /steps/step_<n>/{ux,uy,p,vorticity}, attribute "time").
#
# External packages: FFTW.jl (rfft/rfftfreq) and Plots.jl (savefig),
# alongside HDF5.jl and Printf already used elsewhere in this project.

using HDF5
using Printf
using FFTW
using Plots

# ----------------------------------------------------------------------
# Strouhal number
# ----------------------------------------------------------------------

# Estimates the dominant vortex-shedding frequency from the lift-
# coefficient time history via its (real) FFT, discarding the first
# t_start_frac of the run so the initial transient -- the symmetric wake
# breaking down and the shedding amplitude growing to its limit cycle --
# doesn't contaminate the spectrum. Assumes t_hist is uniformly sampled
# (true here, since it's just step*dt from run_von_karman's fixed-dt time
# loop).
#
# Returns (f_dominant, st, freqs, spectrum) so the caller can also plot
# the full spectrum.
function estimate_strouhal(t_hist, cl_hist, u_inf, d; t_start_frac = 0.5)
    n = length(cl_hist)
    n0 = max(1, Int(round(t_start_frac * n)))
    t_tail = t_hist[n0:end]
    cl_tail = cl_hist[n0:end]
    n_tail = length(cl_tail)

    dt = (t_tail[end] - t_tail[1]) / (n_tail - 1)
    cl_mean = sum(cl_tail) / n_tail
    cl_fluct = cl_tail .- cl_mean

    spectrum = abs.(rfft(cl_fluct))
    freqs = rfftfreq(n_tail, 1.0 / dt)

    # skip the zero-frequency (mean, already removed) bin when hunting
    # for the shedding peak
    idx_peak = argmax(spectrum[2:end]) + 1
    f_dominant = freqs[idx_peak]
    st = f_dominant * d / u_inf

    return f_dominant, st, freqs, spectrum
end

# ----------------------------------------------------------------------
# Validation against literature reference figures
# ----------------------------------------------------------------------

# Sanity-checks the computed mean drag, lift amplitude, and Strouhal
# number against literature figures for a SINGLE UNCONFINED circular
# cylinder at the given Re -- appropriate for this project's
# von_karman.yaml mesh, whose ~12.5% blockage ratio was deliberately
# chosen to be low. Reference numbers:
#   St     ~ Roshko's (1954) correlation St = 0.198*(1 - 19.7/Re)
#   Cd     ~ 1.2-1.5   (commonly cited unconfined Re=100 range)
#   Cl'    ~ 0.15-0.35 (lift-coefficient oscillation amplitude)
#
# NOTE: these are deliberately NOT the Schafer-Turek 2D-2 benchmark's own
# figures (Cd ~ 3.2, Cl' ~ 1.0, St ~ 0.30 at Re=100) -- that benchmark's
# channel is much more confined (~24% blockage), which inflates Cd/Cl
# well above the unconfined values used here. Comparing this run against
# Schafer-Turek's numbers directly, without adjusting for blockage, would
# be misleading; if you want an apples-to-apples Schafer-Turek check, you
# would need a second mesh built with their geometry (channel height
# H=0.41, cylinder D=0.1, off-center), not this one.
#
# Returns (cd_mean, cl_amplitude, passed).
function validate_against_schafer_turek(cd_hist, cl_hist, st, re; t_start_frac = 0.5)
    n = length(cd_hist)
    n0 = max(1, Int(round(t_start_frac * n)))
    cd_tail = cd_hist[n0:end]
    cl_tail = cl_hist[n0:end]

    cd_mean = sum(cd_tail) / length(cd_tail)
    cl_amplitude = (maximum(cl_tail) - minimum(cl_tail)) / 2.0

    st_expected = 0.198 * (1.0 - 19.7 / re)
    cd_range = (1.2, 1.5)
    cl_amp_range = (0.15, 0.35)
    st_range = (st_expected - 0.02, st_expected + 0.02)

    cd_ok = cd_range[1] <= cd_mean <= cd_range[2]
    cl_ok = cl_amp_range[1] <= cl_amplitude <= cl_amp_range[2]
    st_ok = st_range[1] <= st <= st_range[2]

    @printf("  Cd_mean      = %8.4f   (expected ~ %.2f - %.2f)   %s\n",
           cd_mean, cd_range[1], cd_range[2], cd_ok ? "OK" : "CHECK")
    @printf("  Cl_amplitude = %8.4f   (expected ~ %.2f - %.2f)   %s\n",
           cl_amplitude, cl_amp_range[1], cl_amp_range[2], cl_ok ? "OK" : "CHECK")
    @printf("  St           = %8.4f   (Roshko estimate ~ %.4f)   %s\n",
           st, st_expected, st_ok ? "OK" : "CHECK")

    return cd_mean, cl_amplitude, cd_ok && cl_ok && st_ok
end

# ----------------------------------------------------------------------
# Snapshot reading
# ----------------------------------------------------------------------

# Lists every step number saved under /steps in a run_von_karman output
# file, sorted ascending.
function list_snapshot_steps(output_file)
    steps = Int64[]
    h5open(output_file, "r") do fid
        for name in keys(fid["steps"])
            push!(steps, parse(Int64, replace(name, "step_" => "")))
        end
    end
    return sort(steps)
end

# Reads one snapshot back out of the output file.
#
# Returns (xy, ctv, ux, uy, p, vort, t).
function load_snapshot(output_file, step)
    xy = Array{Float64}(undef, 0, 0)
    ctv = Array{Int64}(undef, 0, 0)
    ux = Float64[]; uy = Float64[]; p = Float64[]; vort = Float64[]
    t = 0.0
    h5open(output_file, "r") do fid
        # h5read_c (from mg_driver.jl, pulled in transitively via
        # ns_driver.jl -> mg_driver.jl) undoes HDF5.jl's axis-order
        # reversal for these 2-D datasets; see its comment in
        # mg_driver.jl. ux/uy/p/vorticity are 1-D and unaffected.
        xy = h5read_c(fid, "points")
        ctv = h5read_c(fid, "cell_to_vertex")
        g = fid["steps/step_$step"]
        ux = read(g, "ux")
        uy = read(g, "uy")
        p = read(g, "p")
        vort = read(g, "vorticity")
        t = read(attributes(g)["time"])
    end
    return xy, ctv, ux, uy, p, vort, t
end

# ----------------------------------------------------------------------
# Plots
# ----------------------------------------------------------------------

function plot_force_history(t_hist, cd_hist, cl_hist; outfile = "force_history.png")
    plt = plot(t_hist, cd_hist, label = "Cd", xlabel = "t", ylabel = "force coefficient",
              title = "Drag / lift history", linewidth = 1.5)
    plot!(plt, t_hist, cl_hist, label = "Cl", linewidth = 1.5)
    savefig(plt, outfile)
    return outfile
end

function plot_spectrum(freqs, spectrum, st_target, u_inf, d; outfile = "lift_spectrum.png")
    f_target = st_target * u_inf / d
    plt = plot(freqs, spectrum, xlabel = "frequency", ylabel = "|FFT(Cl - mean(Cl))|",
              title = "Lift-coefficient spectrum", label = "spectrum", linewidth = 1.5)
    vline!(plt, [f_target], label = "dominant peak", linestyle = :dash)
    savefig(plt, outfile)
    return outfile
end

# Quick diagnostic vorticity view as a point cloud colored by vorticity
# (Plots.jl has no built-in unstructured-triangle contour/tripcolor, so
# this scatter-colored rendering is a stand-in; for a publication-quality
# filled contour, open the same run's snapshot in ParaView via the XDMF
# writer ns_postprocess would need to add on top of ns_driver.jl's
# HDF5-only output, per that file's own note).
function plot_vorticity_snapshot(output_file, step; outfile = "vorticity_snapshot.png")
    xy, ctv, ux, uy, p, vort, t = load_snapshot(output_file, step)
    vmax = maximum(abs.(vort)) + 1.0e-12
    plt = scatter(xy[:, 1], xy[:, 2], marker_z = vort, markersize = 1.5, markerstrokewidth = 0,
                 clim = (-vmax, vmax), color = :balance, aspect_ratio = :equal,
                 title = "vorticity at t = $(round(t, digits = 3))", label = "",
                 xlabel = "x", ylabel = "y")
    savefig(plt, outfile)
    return outfile
end

# ----------------------------------------------------------------------
# Top-level convenience driver
# ----------------------------------------------------------------------

# Runs the full postprocessing pipeline on a completed run_von_karman
# result: Strouhal estimation, literature validation, and the three
# diagnostic plots. snapshot_step defaults to the last saved step.
#
# Returns (f_dominant, st, cd_mean, cl_amplitude, passed).
function run_postprocessing(output_file, t_hist, cd_hist, cl_hist, u_inf, d, re;
                            snapshot_step = nothing, t_start_frac = 0.5, verbose = true)
    f_dominant, st, freqs, spectrum = estimate_strouhal(t_hist, cl_hist, u_inf, d; t_start_frac = t_start_frac)
    cd_mean, cl_amplitude, passed =
        validate_against_schafer_turek(cd_hist, cl_hist, st, re; t_start_frac = t_start_frac)

    if verbose
        @printf("dominant shedding frequency f = %.4f  ->  St = %.4f\n", f_dominant, st)
    end

    force_plot = plot_force_history(t_hist, cd_hist, cl_hist)
    spectrum_plot = plot_spectrum(freqs, spectrum, st, u_inf, d)

    steps = list_snapshot_steps(output_file)
    step_to_plot = snapshot_step === nothing ? steps[end] : snapshot_step
    vort_plot = plot_vorticity_snapshot(output_file, step_to_plot)

    if verbose
        println("wrote: $force_plot, $spectrum_plot, $vort_plot")
    end

    return f_dominant, st, cd_mean, cl_amplitude, passed
end
