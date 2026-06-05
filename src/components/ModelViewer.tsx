import React, { Suspense, useState, useEffect } from 'react';
import { Canvas } from '@react-three/fiber';
import { useGLTF, OrbitControls, Environment, Html } from '@react-three/drei';

function LoadingSpinner() {
  return (
    <Html center>
      <div className="flex flex-col items-center gap-3">
        <div className="w-10 h-10 border-4 border-indigo-400 border-t-transparent rounded-full animate-spin" />
        <span className="text-white/80 text-sm font-bold">加载3D模型中...</span>
      </div>
    </Html>
  );
}

function ErrorMessage({ message }: { message: string }) {
  return (
    <Html center>
      <div className="bg-red-900/80 backdrop-blur-md px-6 py-4 rounded-2xl border border-red-500/30 max-w-xs text-center">
        <p className="text-red-200 text-sm font-bold">❌ 3D模型加载失败</p>
        <p className="text-red-300/70 text-xs mt-1">{message}</p>
      </div>
    </Html>
  );
}

function Model({ url, onError }: { url: string; onError: (err: string) => void }) {
  const { scene } = useGLTF(url);
  const [hasError, setHasError] = useState(false);

  useEffect(() => {
    if (!scene) {
      setHasError(true);
      onError('模型文件为空或损坏');
    }
  }, [scene, onError]);

  if (hasError) return null;

  return (
    <primitive
      object={scene}
      scale={1}
      position={[0, 0, 0]}
      rotation={[0, 0, 0]}
    />
  );
}

interface ModelViewerProps {
  modelPath?: string;
  className?: string;
  style?: React.CSSProperties;
  autoRotate?: boolean;
  backgroundColor?: string;
}

export function ModelViewer({
  modelPath = '/models/modelToUse.glb',
  className = '',
  style,
  autoRotate = true,
  backgroundColor = '#050510',
}: ModelViewerProps) {
  const [error, setError] = useState<string | null>(null);
  const [modelExists, setModelExists] = useState(true);

  useEffect(() => {
    fetch(modelPath, { method: 'HEAD' })
      .then(res => setModelExists(res.ok))
      .catch(() => setModelExists(false));
  }, [modelPath]);

  if (!modelExists) {
    return (
      <div className={`flex items-center justify-center ${className}`} style={{
        ...style,
        background: backgroundColor,
        minHeight: style?.minHeight || '400px',
        borderRadius: '1rem',
      }}>
        <div className="text-center p-8">
          <p className="text-gray-400 text-sm font-bold mb-3">🦴 3D模型未就绪</p>
          <p className="text-gray-600 text-xs">请先运行转换脚本:</p>
          <code className="block mt-2 bg-gray-900 text-gray-300 text-xs px-4 py-2 rounded-lg">
            node scripts/convert-model.js
          </code>
        </div>
      </div>
    );
  }

  return (
    <div className={className} style={{ ...style, background: backgroundColor }}>
      <Canvas
        camera={{ position: [3, 2, 5], fov: 45 }}
        style={{ width: '100%', height: '100%', minHeight: style?.minHeight || '400px' }}
        gl={{ antialias: true }}
      >
        {/* 环境光照 */}
        <Environment preset="sunset" />
        <ambientLight intensity={0.5} />
        <directionalLight position={[5, 10, 5]} intensity={1} />
        <directionalLight position={[-5, -5, -5]} intensity={0.3} />
        <spotLight position={[0, 5, 0]} intensity={0.5} angle={0.6} penumbra={0.5} />

        <Suspense fallback={<LoadingSpinner />}>
          {error ? (
            <ErrorMessage message={error} />
          ) : (
            <Model url={modelPath} onError={setError} />
          )}
        </Suspense>

        <OrbitControls
          autoRotate={autoRotate}
          autoRotateSpeed={2}
          enablePan={true}
          enableZoom={true}
          minDistance={1}
          maxDistance={20}
        />
      </Canvas>
    </div>
  );
}
