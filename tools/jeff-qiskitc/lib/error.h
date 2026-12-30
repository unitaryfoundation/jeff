#pragma once

#include <cstdio>
#include <cstdlib>
#include <format>
#include <utility>

namespace jeff_qiskitc {

template <typename... Args>
[[noreturn]] void fail(std::format_string<Args...> message, Args&&... args) {
    std::fputs(std::format(message, std::forward<Args>(args)...).c_str(), stderr);
    std::fputc('\n', stderr);
    std::exit(1);
}

} // namespace jeff_qiskitc
