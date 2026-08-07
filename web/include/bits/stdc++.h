// Web (Emscripten / Clang) compatibility shim for GCC's <bits/stdc++.h>.
//
// <bits/stdc++.h> is a libstdc++ (GCC) convenience header that pulls in the
// whole standard library. Clang — which Emscripten uses — does not ship it, so
// the game's `#include <bits/stdc++.h>` fails to compile for the web target.
// This directory is only on the include path for the Emscripten build (see
// web/build_web.sh); the native desktop build keeps using the real GCC header.
//
// Only C++11 standard headers are listed here (the web build compiles with
// -std=c++11), so this stays compatible with Emscripten's libc++.
#pragma once

// C library facilities
#include <cassert>
#include <cctype>
#include <cerrno>
#include <cfloat>
#include <climits>
#include <clocale>
#include <cmath>
#include <csetjmp>
#include <csignal>
#include <cstdarg>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <cwchar>
#include <cwctype>

// Containers
#include <array>
#include <bitset>
#include <deque>
#include <forward_list>
#include <list>
#include <map>
#include <queue>
#include <set>
#include <stack>
#include <unordered_map>
#include <unordered_set>
#include <vector>

// General
#include <algorithm>
#include <chrono>
#include <complex>
#include <exception>
#include <functional>
#include <initializer_list>
#include <iterator>
#include <limits>
#include <locale>
#include <memory>
#include <new>
#include <numeric>
#include <random>
#include <ratio>
#include <regex>
#include <stdexcept>
#include <string>
#include <tuple>
#include <type_traits>
#include <typeindex>
#include <typeinfo>
#include <utility>
#include <valarray>

// I/O
#include <fstream>
#include <iomanip>
#include <ios>
#include <iosfwd>
#include <iostream>
#include <istream>
#include <ostream>
#include <sstream>
#include <streambuf>
