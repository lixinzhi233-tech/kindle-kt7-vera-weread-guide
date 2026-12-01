# Kindle KT7（6HN）5.20.2.0.1：Véra 越狱与微读 0.4.2 实测记录

这是一次在以下设备上**实际成功**的实验记录：

- 设备：Kindle 2026 / KT7 / Prosecco
- 设备代码：`6HN`
- 固件：`5.20.2.0.1`
- 应用：微读·Kindle `0.4.2`
- 越狱方式：Véra KT7 专用书籍 + Rootless KPM

> 重要：这不是“所有 KT7 都已获官方完整支持”的声明，也不是可以不核对型号就照抄的通用脚本。固件、设备代码或文件版本不同，都应重新核验。

## 推荐使用方式：把资料交给 AI 核验后操作

不要只把脚本直接复制到另一台 Kindle。建议把本仓库完整下载，并把以下信息一起交给能读取文件、日志和 Kindle USB 目录的 AI：

1. Kindle 的准确型号与设备代码；
2. 完整固件版本；
3. Kindle 当前根目录、`documents` 和 `kmc` 目录结构；
4. 本仓库的 `docs/实测安装记录.md`；
5. `bridge/` 中的启动桥文件；
6. 自行从 Isword 作者处取得的 `微读·kindle-0.4.2.zip`；
7. 执行后生成的日志。

可以直接对 AI 这样说：

> 请先阅读这个仓库的实测记录和脚本，核对我的 Kindle 型号、设备代码、固件版本及现有文件。不要直接执行，也不要套用 KT6 文件。先说明兼容性、备份和风险；确认完全匹配后，再分步骤放置文件，每一步检查日志和结果。不要升级固件、恢复出厂或删除未知文件。

## 获取微读 0.4.2 安装包

本仓库**不包含完整的微读程序**。请前往哔哩哔哩关注作者 **Isword**，按照作者在哔哩哔哩提供的方式取得原始安装包：

```text
微读·kindle-0.4.2.zip
```

下载后不要直接使用来路不明的转载包。先让 AI 或校验工具确认文件的 SHA-256；本次实测文件为：

```text
3a505b9cbd5a417b920e1eb3a7562eec91fbaf806a7218b0b02f834134bd9813
```

把安装包、本仓库资料、Kindle 的准确型号和固件版本一起交给 AI。安装包版本或校验值不同时，应先重新判断兼容性，不要强行照搬本教程。

## 本次真正成功的启动链路

```text
documents/微读·kindle.run_emergency
  → /mnt/us/emergency.sh
  → /var/local/kmc/sbin/kpm.sh launch weread
  → /mnt/us/kmc/kpm/packages/weread/launch.sh
  → 重新以 exec 挂载 /mnt/us
  → /mnt/us/weread/start.sh
```

成功的关键不是“给序列号生成白名单”，而是：

- 使用与 KT7、固件 `5.20.2.0.1` 对应的 Véra 触发文件；
- Rootless KPM 已经正确落地；
- 通过 `emergency.sh` 衔接 KPM；
- 启动微读前，将重启后恢复为 `noexec` 的 `/mnt/us` 重新挂载为可执行。

## 仓库内容

- `docs/实测安装记录.md`：完整过程、校验值、成功状态、失败尝试与排错方法；
- `bridge/Kindle-root/emergency.sh`：放在 Kindle USB 根目录的启动桥；
- `bridge/packages/weread/launch.sh`：KPM 的微读启动脚本；
- `bridge/Kindle-documents/微读·kindle.run_emergency`：图书馆中的触发入口；
- `KT7-微读启动桥.zip`：上述启动桥的便携压缩包。

这里的启动桥不是完整的微读应用，不能代替从 Isword 作者处取得的 `微读·kindle-0.4.2.zip`。

## 已确认无效或不应照搬的做法

- 给这台 KT7 使用 KT6 的越狱文件；
- 把“序列号白名单”当作本次成功所必需的步骤；
- 在普通搜索框输入 `;kpm` 并期待启动 KPM；
- 看到 FBInk 对 `6HN` 的显示错误，就断定 KPM 更新失败；
- 在未核对设备和固件时盲目替换 `emergency.sh`；
- 越狱后升级固件、恢复出厂或删除不认识的保护文件。

## 风险说明

越狱和第三方程序可能造成数据丢失、启动异常、保修影响，甚至设备无法正常使用。请先备份个人文档，保持飞行模式，并阅读完整实测记录。这里保留的是单台设备的成功证据和可复查脚本，不对其他设备结果作保证。

## 上游项目

- [Véra](https://kindlemodding.org/vera/)
- [KindleModding/Vera](https://github.com/KindleModding/Vera)
- [KindleModding/KPM](https://github.com/KindleModding/KPM)

请优先以这些上游项目的最新说明为准。
