// Check instruction-by-instruction round trips through .jeff files and
// truncation when writing to an existing file.
//
//   cmake --build build --target jeff_qiskitc_tests
//   ./build/tests/jeff_qiskitc_tests --gtest_filter='*File*Test*'

#include "jeff_qiskitc.h"
#include "test_utils.h"

#include <gtest/gtest.h>

#include <cstddef>
#include <filesystem>
#include <functional>
#include <string>
#include <system_error>

namespace jeff_qiskitc::test {
namespace {

namespace fs = std::filesystem;

class FileConversionTest : public ::testing::Test {
  protected:
    void SetUp() override {
        const fs::path root = ::testing::TempDir();
        // Reserve a directory so the writer can create a new file even in parallel test runs.
        for (size_t i = 0;; ++i) {
            const auto directory = root / ("jeff_qiskitc_" + std::to_string(i));
            std::error_code error;
            if (fs::create_directory(directory, error)) {
                path = directory / "circuit.jeff";
                return;
            }
            // A concurrent removal can leave create_directory reporting file_exists.
            ASSERT_TRUE(!error || error == std::errc::file_exists)
                << directory << ": " << error.message();
        }
    }

    void TearDown() override {
        if (!path.empty()) {
            fs::remove(path);
            fs::remove(path.parent_path());
        }
    }

    fs::path path;
};

TEST_F(FileConversionTest, TruncatesExistingFile) {
    const CircuitPtr original = buildBellPair();
    qiskitCToJeffFile(original.get(), path.string());
    const auto size = fs::file_size(path);
    fs::resize_file(path, size + 1);

    qiskitCToJeffFile(original.get(), path.string());
    EXPECT_EQ(fs::file_size(path), size);
}

class FileRoundTripTest : public FileConversionTest,
                          public ::testing::WithParamInterface<CircuitCase> {};

TEST_P(FileRoundTripTest, RoundTripsThroughAFile) {
    const CircuitPtr original = GetParam().build();

    qiskitCToJeffFile(original.get(), path.string());

    const CircuitPtr roundtripped(jeffFileToQiskitC(path.string()));

    expectSameCircuit(original.get(), roundtripped.get());
}

INSTANTIATE_TEST_SUITE_P(Circuits, FileRoundTripTest, ::testing::ValuesIn(circuitCases()),
                         circuitCaseName);

} // namespace
} // namespace jeff_qiskitc::test
