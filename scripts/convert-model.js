/**
 * .blend → .glb 一键转换脚本
 *
 * 使用方式:
 *   node scripts/convert-model.js
 *
 * 前提条件:
 *   - Blender 已安装（https://www.blender.org/download/）
 *   - Blender 已加入系统 PATH 环境变量
 *   或者手动转换: 打开 Blender → File → Export → glTF 2.0 (.glb)
 */

import { execSync } from 'child_process';
import { existsSync, statSync } from 'fs';
import { resolve, dirname } from 'path';
import { fileURLToPath } from 'url';

const __dirname = dirname(fileURLToPath(import.meta.url));
const projectRoot = resolve(__dirname, '..');
const blendPath = resolve(projectRoot, 'public/models/modelToUse.blend');
const glbPath = resolve(projectRoot, 'public/models/modelToUse.glb');
const blenderScript = resolve(__dirname, 'blend_to_glb.py');

async function main() {
  console.log('=== 3D模型转换工具 ===\n');

  // 检查 .blend 文件是否存在
  if (!existsSync(blendPath)) {
    console.error(`❌ 未找到模型文件: ${blendPath}`);
    console.log('   请将 .blend 文件放入 public/models/ 目录');
    process.exit(1);
  }

  const blendSize = (statSync(blendPath).size / 1024 / 1024).toFixed(1);
  console.log(`📦 源文件: modelToUse.blend (${blendSize} MB)`);

  // 如果 .glb 已存在且比 .blend 新，跳过
  if (existsSync(glbPath)) {
    const glbTime = statSync(glbPath).mtimeMs;
    const blendTime = statSync(blendPath).mtimeMs;
    if (glbTime > blendTime) {
      const glbSize = (statSync(glbPath).size / 1024 / 1024).toFixed(1);
      console.log(`✅ 模型已是最新: modelToUse.glb (${glbSize} MB)`);
      console.log(`   路径: ${glbPath}`);
      return;
    }
  }

  // 查找 Blender
  const possiblePaths = [
    'blender',
    'C:\\Program Files\\Blender Foundation\\Blender\\blender.exe',
    'C:\\Program Files\\Blender Foundation\\Blender 4.3\\blender.exe',
    'C:\\Program Files\\Blender Foundation\\Blender 4.2\\blender.exe',
    'C:\\Program Files\\Blender Foundation\\Blender 4.1\\blender.exe',
    'C:\\Program Files\\Blender Foundation\\Blender 4.0\\blender.exe',
    'D:\\Program Files\\Blender Foundation\\Blender\\blender.exe',
  ];

  let blenderPath = null;
  for (const p of possiblePaths) {
    try {
      execSync(`"${p}" --version`, { stdio: 'pipe' });
      blenderPath = p;
      break;
    } catch { continue; }
  }

  if (!blenderPath) {
    console.warn('\n⚠️  未检测到 Blender，无法自动转换。');
    console.warn('\n📋 请手动操作一次（以后无需重复）：');
    console.warn('   1. 打开 Blender');
    console.warn('   2. File → Open → 选择 modelToUse.blend');
    console.warn('   3. File → Export → glTF 2.0 (.glb)');
    console.warn(`   4. 保存到: ${glbPath}`);
    console.warn('   5. 设置: Format=glTF Binary, +Draco压缩');
    console.warn('\n   完成后再次启动即可生效。');
    process.exit(0);
  }

  console.log(`🔧 检测到 Blender: ${blenderPath}`);
  console.log('🔄 正在转换 .blend → .glb ...');

  try {
    execSync(
      `"${blenderPath}" --background "${blendPath}" --python "${blenderScript}"`,
      { stdio: 'inherit', cwd: projectRoot }
    );

    if (existsSync(glbPath)) {
      const glbSize = (statSync(glbPath).size / 1024 / 1024).toFixed(1);
      console.log(`\n✅ 转换完成! modelToUse.glb (${glbSize} MB)`);
    }
  } catch (err) {
    console.error('\n❌ 转换失败:', err.message);
    console.error('   请尝试手动导出（见上方说明）');
    process.exit(1);
  }
}

main();
