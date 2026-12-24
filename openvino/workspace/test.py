import openvino as ov

try:
    core = ov.Core()
    print(f"\n[OK] ¡OpenVINO LTS {ov.__version__} funcionando en Docker!")
    print("Hardware detectado para acelerar tu IA:")
    
    for device in core.available_devices:
        device_name = core.get_property(device, "FULL_DEVICE_NAME")
        print(f"  -> [{device}]: {device_name}")
except Exception as e:
    print(f"\n[ERROR] Algo falló al inicializar OpenVINO: {e}")

