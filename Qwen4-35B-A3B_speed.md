
```
./build/bin/llama-server -m ~/llm/Qwen4-35B-A3B-UD-IQ1_S-00001-of-00002.gguf -c 4096 --spec-type draft-mtp --spec-draft-n-max 3 --temp 0.4 --parallel 1 --device Vulkan1
```


i5-1240P 2400MT/s + no GPU -> 4,5 Token/s

i5-1240P 2400MT/s + rx5600xt 6GB -> 12 Token/s

i5-1240P 2400MT/s + rx470 8GB -> 15 Token/s

```
echo high | sudo tee /sys/class/drm/card2/device/power_dpm_force_performance_level
```
i5-1240P 2400MT/s + rx470 8GB -> 17 Token/s

