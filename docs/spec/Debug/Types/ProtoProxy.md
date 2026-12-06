# `ProtoProxy`

A nested function prototype.

`debug.getproto` and `debug.getprotos` return one for an inactive proto.

## Signature

```luau
declare extern type ProtoProxy with
    read CodeHash: number
    function __call(self): ()
end
```

## Summary

### Properties

| Property   | Type     | Description                                      |
| ---------- | -------- | ------------------------------------------------ |
| `CodeHash` | `number` | Read-only signed 32-bit hash of the instructions |

### Call

| Expression | Description                                      |
| ---------- | ------------------------------------------------ |
| `proxy()`  | Returns no values and nested functions don't run |

`debug.info`, `debug.getinfo`, `debug.getconstant`, `debug.getconstants`, `debug.setconstant`, `debug.getproto`, and `debug.getprotos` take a ProtoProxy.

A proto with no nested functions gives an empty `debug.getprotos` result, and `debug.getproto` on it errors.

## Examples

### Reading a nested proto

```luau
local function outer()
    local function inner()
        return "lane"
    end
end

local proxy = debug.getproto(outer, 1)

print(typeof(proxy)) -- ProtoProxy
print(proxy.CodeHash)
print(select("#", proxy())) -- 0
print(debug.info(proxy, "n")) -- inner
```
