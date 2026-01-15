/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  images: {
    domains: [
      "localhost",
      "i.pravatar.cc",
      "picsum.photos",
      "avatars.githubusercontent.com",
      "cdn.jsdelivr.net",
      "cloudflare-ipfs.com",
    ],
  },
  env: {
    API_URL: process.env.API_URL || "http://localhost:3001",
  },
};

export default nextConfig;
