/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  swcMinify: true,
  
  // Image optimization
  images: {
    domains: ['localhost', 'yourdomain.com'], // Add your image domains
    formats: ['image/webp', 'image/avif'],
    deviceSizes: [640, 750, 828, 1080, 1200, 1920, 2048, 3840],
    imageSizes: [16, 32, 48, 64, 96, 128, 256, 384],
  },
  
  // Headers for better caching
  async headers() {
    return [
      {
        source: '/blog/:path*',
        headers: [
          {
            key: 'Cache-Control',
            value: 'public, max-age=300, stale-while-revalidate=600', // 5 min cache, 10 min stale
          },
        ],
      },
      {
        source: '/categories',
        headers: [
          {
            key: 'Cache-Control',
            value: 'public, max-age=1200, stale-while-revalidate=2400', // 20 min cache, 40 min stale
          },
        ],
      },
      {
        source: '/tags',
        headers: [
          {
            key: 'Cache-Control',
            value: 'public, max-age=1500, stale-while-revalidate=3000', // 25 min cache, 50 min stale
          },
        ],
      },
      {
        source: '/analytics',
        headers: [
          {
            key: 'Cache-Control',
            value: 'public, max-age=1800, stale-while-revalidate=3600', // 30 min cache, 60 min stale
          },
        ],
      },
    ]
  },
  
  // Webpack optimization
  webpack: (config, { dev, isServer }) => {
    // Optimize bundle size
    if (!dev && !isServer) {
      config.optimization.splitChunks.chunks = 'all'
      config.optimization.minimize = true
    }
    
    return config
  },
}

module.exports = nextConfig
