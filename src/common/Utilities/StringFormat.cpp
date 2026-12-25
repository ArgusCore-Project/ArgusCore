/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "StringFormat.h"
#include <fmt/format.h>

namespace Trinity::Impl
{
std::string StringVFormat(FormatStringView fmt, FormatArgs args) noexcept
try
{
    return fmt::vformat(fmt, args);
}
catch (std::exception const& formatError)
{
    return fmt::format(R"(An error occurred formatting string "{}" : {})", fmt, formatError.what());
}

void StringVFormatToImpl(fmt::detail::buffer<char>& buffer, FormatStringView fmt, FormatArgs args) noexcept
try
{
    fmt::detail::vformat_to(buffer, fmt, args, {});
}
catch (std::exception const& formatError)
{
    fmt::detail::vformat_to(buffer, FormatStringView(R"(An error occurred formatting string "{}" : {})"), MakeFormatArgs(fmt, formatError.what()), {});
}
}
