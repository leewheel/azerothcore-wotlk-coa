#ifndef WORLD_MCP_JSON_H
#define WORLD_MCP_JSON_H

#include <cstdint>
#include <string>
#include <string_view>
#include <type_traits>
#include <utility>
#include <vector>

// By leewheel 2026-12-23 worldserver MCP：自带的轻量 JSON 读写（不引第三方库，避免额外链接依赖）
// End By leewheel
namespace WorldMcp
{
    class Json
    {
    public:
        enum class Kind { Null, Bool, Int, Double, String, Array, Object };

        Json() = default;

        Json(bool v) : _kind(Kind::Bool), _bool(v) { }

        template <typename T, typename = std::enable_if_t<std::is_integral_v<T> && !std::is_same_v<T, bool>>>
        Json(T v) : _kind(Kind::Int), _int(static_cast<int64_t>(v)) { }

        Json(double v) : _kind(Kind::Double), _double(v) { }
        Json(char const* v) : _kind(Kind::String), _string(v ? v : "") { }
        Json(std::string v) : _kind(Kind::String), _string(std::move(v)) { }
        Json(std::string_view v) : _kind(Kind::String), _string(v) { }

        static Json Null() { return Json(); }
        static Json Bool(bool v) { return Json(v); }
        static Json Int(int64_t v) { return Json(v); }
        static Json Double(double v) { return Json(v); }
        static Json Str(std::string v) { return Json(std::move(v)); }
        static Json Array() { Json j; j._kind = Kind::Array; return j; }
        static Json Object() { Json j; j._kind = Kind::Object; return j; }

        Kind GetKind() const { return _kind; }
        bool IsNull() const { return _kind == Kind::Null; }
        bool IsObject() const { return _kind == Kind::Object; }
        bool IsArray() const { return _kind == Kind::Array; }
        bool IsString() const { return _kind == Kind::String; }
        bool IsBool() const { return _kind == Kind::Bool; }
        bool IsNumber() const { return _kind == Kind::Int || _kind == Kind::Double; }

        // 对象设置成员 / 数组追加元素
        Json& Set(std::string key, Json value);
        Json& Push(Json value);

        Json const* Find(std::string_view key) const;
        std::vector<std::pair<std::string, Json>> const& Members() const { return _object; }
        std::vector<Json> const& Items() const { return _array; }
        std::size_t Size() const;

        // 安全读取：类型不符回落到默认值，不抛异常
        std::string AsString(std::string def = std::string()) const;
        std::string GetString(std::string_view key, std::string def = std::string()) const;
        int64_t AsInt(int64_t def = 0) const;
        int64_t GetInt(std::string_view key, int64_t def = 0) const;
        bool AsBool(bool def = false) const;
        bool GetBool(std::string_view key, bool def = false) const;
        double AsDouble(double def = 0.0) const;
        double GetDouble(std::string_view key, double def = 0.0) const;

        // 序列化与解析（解析失败在 error 里给中文原因）
        std::string Dump() const;
        static bool Parse(std::string_view text, Json& out, std::string& error);

    private:
        Kind _kind = Kind::Null;
        bool _bool = false;
        int64_t _int = 0;
        double _double = 0.0;
        std::string _string;
        std::vector<Json> _array;
        std::vector<std::pair<std::string, Json>> _object;
    };
}

#endif
