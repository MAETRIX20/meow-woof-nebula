"""Blender → glTF 2.0 (.glb) 导出脚本
用法: blender --background public/models/modelToUse.blend --python scripts/blend_to_glb.py

自动导出到 public/models/modelToUse.glb
"""
import bpy
import os

output_path = os.path.join(
    os.path.dirname(bpy.data.filepath),
    "modelToUse.glb"
)

# 选择所有对象
bpy.ops.object.select_all(action='SELECT')

# 应用变换
bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)

# 导出为 glTF 2.0 Binary (.glb)
bpy.ops.export_scene.gltf(
    filepath=output_path,
    export_format='GLB',
    export_draco_mesh_compression_enable=True,
    export_texcoords=True,
    export_normals=True,
    export_materials=True,
    export_apply=True,
)

print(f"\n✅ 导出成功: {output_path}")
print(f"   文件大小: {os.path.getsize(output_path) / 1024 / 1024:.1f} MB")
