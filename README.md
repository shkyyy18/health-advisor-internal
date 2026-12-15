# 健康顾问 | Health Advisor

把运动、睡眠、身体测量和饮食记录留在自己的电脑上，用本机服务整理和查询。项目支持 Strava，也可配合 [Mi Fitness Data Bridge](https://github.com/shkyyy18/mi_fitness_data_bridge) 使用。外部数据源需要单独配置，本仓库不附带个人档案、数据库或登录信息。

## 在本机运行

使用 Python 3.11 或更高版本。在项目根目录创建并激活虚拟环境，再执行：

```sh
python -m pip install -e ".[dev]"
python -m pytest -q
python -m uvicorn app.main:app --host 127.0.0.1 --port 8000
```

启动后访问 `http://127.0.0.1:8000/health` 检查服务，打开 `/mobile` 记录饮食，或用 `/api/summary` 查看摘要。旧版看板首页已停止使用。

先用合成数据跑测试。接入自己的数据前，核对来源、日期、时区和单位；两台设备记录同一次运动时，先确认是否重复。没有记录不等于测量值为零。本工具不用于诊断或治疗。

## 隐私与反馈

运行数据、配置和导出文件应留在本机，不要提交到 Git。反馈问题时请注明版本、操作系统、复现步骤及预期结果。只附自行构造的示例；不要上传健康记录、定位轨迹、截图、完整日志或账号凭据。

## English

Review workouts, sleep, body measurements and meals on your computer. The optional Strava and Mi Fitness integrations require separate setup. Python 3.11+ is required. Run the commands above in an activated virtual environment. Tests use synthetic samples. Keep the server on localhost and share only fictional examples in issue reports. This application is not a medical device.
