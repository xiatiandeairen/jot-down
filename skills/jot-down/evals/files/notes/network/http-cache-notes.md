# HTTP 缓存笔记
> 浏览器缓存相关的零散记录。

- no-cache 的意思是可以存，但用之前要先问服务器。（2026-09-03，看法）
- 协商缓存靠 ETag / If-None-Match，命中返回 304。（2026-09-03，查证：MDN HTTP caching）
- max-age 优先于 Expires。（2026-09-03，查证：RFC 9111 §5.3）
