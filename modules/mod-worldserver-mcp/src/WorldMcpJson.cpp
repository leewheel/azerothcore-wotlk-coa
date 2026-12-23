#include "WorldMcpJson.h"

#include <charconv>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <limits>

// By leewheel 2026-12-23 worldserver MCP：轻量 JSON 解析与序列化实现
// End By leewheel
namespace WorldMcp
{
    namespace
    {
        constexpr int MaxParseDepth = 64;
        constexpr size_t MaxParseStringBytes = 256 * 1024;

        void AppendUtf8(std::string& out, uint32_t cp)
        {
            if (cp <= 0x7F)
            {
                out.push_back(static_cast<char>(cp));
            }
            else if (cp <= 0x7FF)
            {
                out.push_back(static_cast<char>(0xC0 | (cp >> 6)));
                out.push_back(static_cast<char>(0x80 | (cp & 0x3F)));
            }
            else if (cp <= 0xFFFF)
            {
                out.push_back(static_cast<char>(0xE0 | (cp >> 12)));
                out.push_back(static_cast<char>(0x80 | ((cp >> 6) & 0x3F)));
                out.push_back(static_cast<char>(0x80 | (cp & 0x3F)));
            }
            else
            {
                out.push_back(static_cast<char>(0xF0 | (cp >> 18)));
                out.push_back(static_cast<char>(0x80 | ((cp >> 12) & 0x3F)));
                out.push_back(static_cast<char>(0x80 | ((cp >> 6) & 0x3F)));
                out.push_back(static_cast<char>(0x80 | (cp & 0x3F)));
            }
        }

        void DumpString(std::string& out, std::string const& value)
        {
            out.push_back('"');
            for (unsigned char c : value)
            {
                switch (c)
                {
                    case '"': out += "\\\""; break;
                    case '\\': out += "\\\\"; break;
                    case '\b': out += "\\b"; break;
                    case '\f': out += "\\f"; break;
                    case '\n': out += "\\n"; break;
                    case '\r': out += "\\r"; break;
                    case '\t': out += "\\t"; break;
                    default:
                        if (c < 0x20)
                        {
                            char buf[8];
                            std::snprintf(buf, sizeof(buf), "\\u%04x", static_cast<unsigned>(c));
                            out += buf;
                        }
                        else
                        {
                            // UTF-8 原样输出（数据库与日志均为 UTF-8）
                            out.push_back(static_cast<char>(c));
                        }
                        break;
                }
            }
            out.push_back('"');
        }

        class Parser
        {
        public:
            explicit Parser(std::string_view text) : _text(text) { }

            bool ParseRoot(Json& out, std::string& error)
            {
                SkipWs();
                if (!ParseValue(out, error, 0))
                    return false;
                SkipWs();
                if (_pos != _text.size())
                {
                    error = "JSON 末尾存在多余内容";
                    return false;
                }
                return true;
            }

        private:
            void SkipWs()
            {
                while (_pos < _text.size())
                {
                    char c = _text[_pos];
                    if (c == ' ' || c == '\t' || c == '\n' || c == '\r')
                        ++_pos;
                    else
                        break;
                }
            }

            bool Fail(std::string& error, std::string const& message)
            {
                error = message + "（位置 " + std::to_string(_pos) + "）";
                return false;
            }

            bool ParseValue(Json& out, std::string& error, int depth)
            {
                if (depth > MaxParseDepth)
                    return Fail(error, "JSON 嵌套层数超过上限");
                SkipWs();
                if (_pos >= _text.size())
                    return Fail(error, "JSON 意外结束");
                char c = _text[_pos];
                if (c == '{') return ParseObject(out, error, depth);
                if (c == '[') return ParseArray(out, error, depth);
                if (c == '"')
                {
                    std::string value;
                    if (!ParseString(value, error))
                        return false;
                    out = Json(std::move(value));
                    return true;
                }
                if (c == 't')
                {
                    if (_text.substr(_pos, 4) != "true")
                        return Fail(error, "无效的字面量");
                    _pos += 4;
                    out = Json(true);
                    return true;
                }
                if (c == 'f')
                {
                    if (_text.substr(_pos, 5) != "false")
                        return Fail(error, "无效的字面量");
                    _pos += 5;
                    out = Json(false);
                    return true;
                }
                if (c == 'n')
                {
                    if (_text.substr(_pos, 4) != "null")
                        return Fail(error, "无效的字面量");
                    _pos += 4;
                    out = Json();
                    return true;
                }
                if (c == '-' || (c >= '0' && c <= '9'))
                    return ParseNumber(out, error);
                return Fail(error, "出现无法识别的字符");
            }

            bool ParseNumber(Json& out, std::string& error)
            {
                size_t start = _pos;
                bool isFloat = false;
                if (_pos < _text.size() && _text[_pos] == '-')
                    ++_pos;
                while (_pos < _text.size() && _text[_pos] >= '0' && _text[_pos] <= '9')
                    ++_pos;
                if (_pos < _text.size() && _text[_pos] == '.')
                {
                    isFloat = true;
                    ++_pos;
                    while (_pos < _text.size() && _text[_pos] >= '0' && _text[_pos] <= '9')
                        ++_pos;
                }
                if (_pos < _text.size() && (_text[_pos] == 'e' || _text[_pos] == 'E'))
                {
                    isFloat = true;
                    ++_pos;
                    if (_pos < _text.size() && (_text[_pos] == '+' || _text[_pos] == '-'))
                        ++_pos;
                    while (_pos < _text.size() && _text[_pos] >= '0' && _text[_pos] <= '9')
                        ++_pos;
                }
                std::string token(_text.substr(start, _pos - start));
                if (token.empty() || token == "-")
                    return Fail(error, "数字格式无效");
                if (!isFloat)
                {
                    int64_t value = 0;
                    auto result = std::from_chars(token.data(), token.data() + token.size(), value);
                    if (result.ec == std::errc() && result.ptr == token.data() + token.size())
                    {
                        out = Json(value);
                        return true;
                    }
                }
                char* end = nullptr;
                double d = std::strtod(token.c_str(), &end);
                if (end != token.c_str() + token.size() || !std::isfinite(d))
                    return Fail(error, "数字格式无效");
                out = Json(d);
                return true;
            }

            bool ParseHex4(uint32_t& out, std::string& error)
            {
                if (_pos + 4 > _text.size())
                    return Fail(error, "\\u 转义不完整");
                uint32_t value = 0;
                for (int i = 0; i < 4; ++i)
                {
                    char c = _text[_pos + i];
                    value <<= 4;
                    if (c >= '0' && c <= '9') value |= static_cast<uint32_t>(c - '0');
                    else if (c >= 'a' && c <= 'f') value |= static_cast<uint32_t>(c - 'a' + 10);
                    else if (c >= 'A' && c <= 'F') value |= static_cast<uint32_t>(c - 'A' + 10);
                    else return Fail(error, "\\u 转义包含非法字符");
                }
                _pos += 4;
                out = value;
                return true;
            }

            bool ParseString(std::string& out, std::string& error)
            {
                if (_pos >= _text.size() || _text[_pos] != '"')
                    return Fail(error, "字符串缺少起始引号");
                ++_pos;
                out.clear();
                while (_pos < _text.size())
                {
                    unsigned char c = static_cast<unsigned char>(_text[_pos]);
                    if (c == '"')
                    {
                        ++_pos;
                        return true;
                    }
                    if (c == '\\')
                    {
                        ++_pos;
                        if (_pos >= _text.size())
                            return Fail(error, "转义序列不完整");
                        char esc = _text[_pos++];
                        switch (esc)
                        {
                            case '"': out.push_back('"'); break;
                            case '\\': out.push_back('\\'); break;
                            case '/': out.push_back('/'); break;
                            case 'b': out.push_back('\b'); break;
                            case 'f': out.push_back('\f'); break;
                            case 'n': out.push_back('\n'); break;
                            case 'r': out.push_back('\r'); break;
                            case 't': out.push_back('\t'); break;
                            case 'u':
                            {
                                uint32_t code = 0;
                                if (!ParseHex4(code, error))
                                    return false;
                                if (code >= 0xD800 && code <= 0xDBFF)
                                {
                                    // 代理对：必须紧跟 \uDC00-\uDFFF
                                    if (_pos + 2 > _text.size() || _text[_pos] != '\\' || _text[_pos + 1] != 'u')
                                        return Fail(error, "UTF-16 代理对不完整");
                                    _pos += 2;
                                    uint32_t low = 0;
                                    if (!ParseHex4(low, error))
                                        return false;
                                    if (low < 0xDC00 || low > 0xDFFF)
                                        return Fail(error, "UTF-16 低代理无效");
                                    code = 0x10000 + ((code - 0xD800) << 10) + (low - 0xDC00);
                                }
                                else if (code >= 0xDC00 && code <= 0xDFFF)
                                {
                                    return Fail(error, "孤立的 UTF-16 低代理");
                                }
                                AppendUtf8(out, code);
                                break;
                            }
                            default:
                                return Fail(error, "未知的转义字符");
                        }
                    }
                    else
                    {
                        out.push_back(static_cast<char>(c));
                        ++_pos;
                    }
                    if (out.size() > MaxParseStringBytes)
                        return Fail(error, "字符串长度超过上限");
                }
                return Fail(error, "字符串缺少结束引号");
            }

            bool ParseArray(Json& out, std::string& error, int depth)
            {
                ++_pos; // [
                Json arr = Json::Array();
                SkipWs();
                if (_pos < _text.size() && _text[_pos] == ']')
                {
                    ++_pos;
                    out = std::move(arr);
                    return true;
                }
                while (true)
                {
                    Json item;
                    if (!ParseValue(item, error, depth + 1))
                        return false;
                    arr.Push(std::move(item));
                    SkipWs();
                    if (_pos >= _text.size())
                        return Fail(error, "数组缺少结束符");
                    if (_text[_pos] == ',')
                    {
                        ++_pos;
                        continue;
                    }
                    if (_text[_pos] == ']')
                    {
                        ++_pos;
                        out = std::move(arr);
                        return true;
                    }
                    return Fail(error, "数组元素之间缺少逗号");
                }
            }

            bool ParseObject(Json& out, std::string& error, int depth)
            {
                ++_pos; // {
                Json obj = Json::Object();
                SkipWs();
                if (_pos < _text.size() && _text[_pos] == '}')
                {
                    ++_pos;
                    out = std::move(obj);
                    return true;
                }
                while (true)
                {
                    SkipWs();
                    std::string key;
                    if (!ParseString(key, error))
                        return false;
                    SkipWs();
                    if (_pos >= _text.size() || _text[_pos] != ':')
                        return Fail(error, "对象成员缺少冒号");
                    ++_pos;
                    Json value;
                    if (!ParseValue(value, error, depth + 1))
                        return false;
                    obj.Set(std::move(key), std::move(value));
                    SkipWs();
                    if (_pos >= _text.size())
                        return Fail(error, "对象缺少结束符");
                    if (_text[_pos] == ',')
                    {
                        ++_pos;
                        continue;
                    }
                    if (_text[_pos] == '}')
                    {
                        ++_pos;
                        out = std::move(obj);
                        return true;
                    }
                    return Fail(error, "对象成员之间缺少逗号");
                }
            }

            std::string_view _text;
            size_t _pos = 0;
        };

        void DumpValue(std::string& out, Json const& value)
        {
            switch (value.GetKind())
            {
                case Json::Kind::Null:
                    out += "null";
                    break;
                case Json::Kind::Bool:
                    out += value.AsBool() ? "true" : "false";
                    break;
                case Json::Kind::Int:
                    out += std::to_string(value.AsInt());
                    break;
                case Json::Kind::Double:
                {
                    double d = value.AsDouble();
                    if (!std::isfinite(d))
                    {
                        out += "null";
                        break;
                    }
                    char buf[64];
                    auto res = std::to_chars(buf, buf + sizeof(buf), d);
                    if (res.ec == std::errc())
                        out.append(buf, static_cast<size_t>(res.ptr - buf));
                    else
                        out += "0";
                    break;
                }
                case Json::Kind::String:
                    DumpString(out, value.AsString());
                    break;
                case Json::Kind::Array:
                {
                    out.push_back('[');
                    bool first = true;
                    for (Json const& item : value.Items())
                    {
                        if (!first)
                            out.push_back(',');
                        first = false;
                        DumpValue(out, item);
                    }
                    out.push_back(']');
                    break;
                }
                case Json::Kind::Object:
                {
                    out.push_back('{');
                    bool first = true;
                    for (auto const& member : value.Members())
                    {
                        if (!first)
                            out.push_back(',');
                        first = false;
                        DumpString(out, member.first);
                        out.push_back(':');
                        DumpValue(out, member.second);
                    }
                    out.push_back('}');
                    break;
                }
            }
        }
    }

    Json& Json::Set(std::string key, Json value)
    {
        if (_kind != Kind::Object)
        {
            _kind = Kind::Object;
            _array.clear();
            _string.clear();
        }
        for (auto& member : _object)
        {
            if (member.first == key)
            {
                member.second = std::move(value);
                return *this;
            }
        }
        _object.emplace_back(std::move(key), std::move(value));
        return *this;
    }

    Json& Json::Push(Json value)
    {
        if (_kind != Kind::Array)
        {
            _kind = Kind::Array;
            _object.clear();
            _string.clear();
        }
        _array.push_back(std::move(value));
        return *this;
    }

    Json const* Json::Find(std::string_view key) const
    {
        if (_kind != Kind::Object)
            return nullptr;
        for (auto const& member : _object)
        {
            if (member.first == key)
                return &member.second;
        }
        return nullptr;
    }

    std::size_t Json::Size() const
    {
        switch (_kind)
        {
            case Kind::Array: return _array.size();
            case Kind::Object: return _object.size();
            case Kind::String: return _string.size();
            default: return 0;
        }
    }

    std::string Json::AsString(std::string def) const
    {
        if (_kind == Kind::String)
            return _string;
        if (_kind == Kind::Int)
            return std::to_string(_int);
        if (_kind == Kind::Bool)
            return _bool ? "true" : "false";
        return def;
    }

    std::string Json::GetString(std::string_view key, std::string def) const
    {
        Json const* value = Find(key);
        return value ? value->AsString(std::move(def)) : def;
    }

    int64_t Json::AsInt(int64_t def) const
    {
        if (_kind == Kind::Int)
            return _int;
        if (_kind == Kind::Double)
            return static_cast<int64_t>(_double);
        if (_kind == Kind::Bool)
            return _bool ? 1 : 0;
        if (_kind == Kind::String && !_string.empty())
        {
            char* end = nullptr;
            long long parsed = std::strtoll(_string.c_str(), &end, 10);
            if (end && *end == '\0')
                return static_cast<int64_t>(parsed);
        }
        return def;
    }

    int64_t Json::GetInt(std::string_view key, int64_t def) const
    {
        Json const* value = Find(key);
        return value ? value->AsInt(def) : def;
    }

    bool Json::AsBool(bool def) const
    {
        if (_kind == Kind::Bool)
            return _bool;
        if (_kind == Kind::Int)
            return _int != 0;
        if (_kind == Kind::String)
            return _string == "true" || _string == "1";
        return def;
    }

    bool Json::GetBool(std::string_view key, bool def) const
    {
        Json const* value = Find(key);
        return value ? value->AsBool(def) : def;
    }

    double Json::AsDouble(double def) const
    {
        if (_kind == Kind::Double)
            return _double;
        if (_kind == Kind::Int)
            return static_cast<double>(_int);
        return def;
    }

    double Json::GetDouble(std::string_view key, double def) const
    {
        Json const* value = Find(key);
        return value ? value->AsDouble(def) : def;
    }

    std::string Json::Dump() const
    {
        std::string out;
        out.reserve(256);
        DumpValue(out, *this);
        return out;
    }

    bool Json::Parse(std::string_view text, Json& out, std::string& error)
    {
        Parser parser(text);
        return parser.ParseRoot(out, error);
    }
}
