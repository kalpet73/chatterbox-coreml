import Testing
@testable import ChatterboxCoreML

/// The per-call synthesis options the kalpet73 fork adds (`GenerationOptions.flowSteps`, `.synthPriority`): by default
/// the pipeline does exactly what upstream does; a call may run fewer flow steps and raise the synth leg's priority.
struct CallOptionsTests {
    @Test func defaultsKeepUpstreamBehaviour() {
        let options = GenerationOptions()
        #expect(options.flowSteps == nil)
        #expect(options.synthPriority == .utility)
        #expect(GenerationOptions.default.flowSteps == nil)
        #expect(GenerationOptions.multilingual(language: "ru").synthPriority == .utility)
    }

    @Test func aCallMaySetBoth() {
        var options = GenerationOptions.default
        options.flowSteps = 1
        options.synthPriority = .userInitiated
        #expect(options.flowSteps == 1)
        #expect(options.synthPriority == .userInitiated)
    }

    @Test func theCallsStepsWinOverTheLoadedCountAndNeverFallBelowOne() {
        #expect(SynthRunner.flowSteps(nil, loaded: 2) == 2)
        #expect(SynthRunner.flowSteps(nil, loaded: 10) == 10)
        #expect(SynthRunner.flowSteps(1, loaded: 2) == 1)
        #expect(SynthRunner.flowSteps(3, loaded: 2) == 3)
        #expect(SynthRunner.flowSteps(0, loaded: 2) == 1)
        #expect(SynthRunner.flowSteps(-4, loaded: 10) == 1)
    }
}
