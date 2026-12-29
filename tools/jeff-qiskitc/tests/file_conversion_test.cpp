// Round-trip tests for the .jeff-file wrapper functions:
// QkCircuit -> qiskitCToJeffFile -> (real file on disk) ->
// jeffFileToQiskitC -> QkCircuit, checked instruction-by-instruction
// against the original.
//
// Unlike circuit_conversion_test.cpp (which round-trips through the
// in-memory Reader/Array<word> API), this exercises the actual file I/O
// path: open/write/close then open/read/close via real file descriptors.
//
//   cmake --build build --target jeff_qiskitc_tests
//   ./build/tests/jeff_qiskitc_tests --gtest_filter='*FileRoundTripTest*'

#include "jeff_qiskitc.h"
#include "test_utils.h"

#include <gtest/gtest.h>
#include <stdlib.h> // NOLINT(modernize-deprecated-headers) POSIX declares mkstemp here.
#include <unistd.h>

#include <cerrno>
#include <cstring>
#include <functional>
#include <string>

namespace jeff_qiskitc::test {
namespace {

class FileRoundTripTest : public ::testing::TestWithParam<CircuitCase> {
  protected:
    void SetUp() override {
        std::string pathTemplate = "/tmp/jeff_qiskitc_test_XXXXXX";
        const int fd = mkstemp(pathTemplate.data());
        ASSERT_GE(fd, 0) << "failed to create temp file: " << std::strerror(errno);
        close(fd);
        path = pathTemplate;
    }

    // Runs even when the test body returns early from a failed assertion.
    void TearDown() override {
        if (!path.empty()) {
            unlink(path.c_str());
        }
    }

    std::string path;
};

TEST_P(FileRoundTripTest, RoundTripsThroughAFile) {
    const CircuitPtr original = GetParam().build();

    qiskitCToJeffFile(original.get(), path);

    const CircuitPtr roundtripped(jeffFileToQiskitC(path));

    expectSameCircuit(original.get(), roundtripped.get());
}

INSTANTIATE_TEST_SUITE_P(Circuits, FileRoundTripTest, ::testing::ValuesIn(circuitCases()),
                         circuitCaseName);

} // namespace
} // namespace jeff_qiskitc::test
