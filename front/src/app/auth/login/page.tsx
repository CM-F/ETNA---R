"use client";

import React, { useState } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";

import { Container } from "@/components/layout/Container";

import { Button } from "@/components/ui/Button";
import { Input } from "@/components/ui/Input";
import { Logo } from "@/components/ui/Logo";

import { Card, CardContent, CardHeader } from "@/components/ui/Card";

import { authService } from "@/lib/api/auth";

import { Eye, EyeOff } from "lucide-react";

export default function LoginPage() {
  const router = useRouter();

  // ================= Setters and Getters
  const [showPassword, setShowPassword] = useState(false);
  const [isLoading, setIsLoading] = useState(false);
  const [formData, setFormData] = useState({
    email: "",
    password: "",
  });

  const [errors, setErrors] = useState({
    email: "",
    password: "",
    general: "",
  });

  // ==================== Functions
  const validateEmail = (email: string): boolean => {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return emailRegex.test(email);
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setErrors({ email: "", password: "", general: "" });

    let hasError = false;
    const newErrors = { email: "", password: "", general: "" };

    // Validation côté client
    if (!formData.email) {
      newErrors.email = "Email is required.";
      hasError = true;
    } else if (!validateEmail(formData.email)) {
      newErrors.email = "Please insert a valid email.";
      hasError = true;
    }

    if (!formData.password) {
      newErrors.password = "Password is required.";
      hasError = true;
    }

    if (hasError) {
      setErrors(newErrors);
      return;
    }

    setIsLoading(true);

    try {
      console.log("Tentative de connexion à:", process.env.NEXT_PUBLIC_API_URL);
      console.log("Email:", formData.email);

      const response = await authService.login({
        email: formData.email,
        password: formData.password,
      });

      console.log("Login successful:", response.user);

      // Redirection selon le rôle
      if (response.user.isHost) {
        router.push("/host");
      } else if (response.user.isAdmin) {
        router.push("/admin");
      } else {
        router.push("/");
      }
    } catch (error: any) {
      console.error("Login error:", error);
      setErrors({
        email: "",
        password: "",
        general: error.message || "Invalid email or password.",
      });
    } finally {
      setIsLoading(false);
    }
  };

  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const { name, value } = e.target;
    setFormData((prev) => ({ ...prev, [name]: value }));
    // Clear error when user starts typing
    if (errors[name as keyof typeof errors]) {
      setErrors((prev) => ({ ...prev, [name]: "" }));
    }
  };

  return (
    <main className="min-h-screen flex items-center justify-center py-12 bg-background-light">
      <Container size="sm">
        <Card variant="reserve" className="max-w-md mx-auto">
          <CardHeader>
            <div className="text-center mb-2">
              <Link href="/" className="inline-flex items-center gap-2 mb-4">
                <Logo />
              </Link>
              <h1 className="font-yaldevi text-3xl font-bold mt-4">
                Welcome back
              </h1>
              <p className="mt-4"> Log in to your account</p>
            </div>
          </CardHeader>

          <CardContent>
            <form onSubmit={handleSubmit} className="space-y-4">
              {errors.general && (
                <div className="p-3 bg-red-50 border-2 border-red-300 rounded-lg">
                  <p className="text-sm text-red-600">{errors.general}</p>
                </div>
              )}
              {/* ------------ Email ---------------- */}
              <Input
                label="Email"
                type="email"
                name="email"
                placeholder="Email"
                value={formData.email}
                onChange={handleInputChange}
                error={errors.email}
                fullWidth
                disabled={isLoading}
              />

              {/* ------------ Password ---------------- */}
              <div className="relative">
                <Input
                  label="Password"
                  type={showPassword ? "text" : "password"}
                  name="password"
                  placeholder="Password"
                  value={formData.password}
                  onChange={handleInputChange}
                  error={errors.password}
                  fullWidth
                  disabled={isLoading}
                />
                <button
                  type="button"
                  className="absolute right-3 top-[38px] text-gray-400 hover:text-gray-600"
                  onClick={() => setShowPassword(!showPassword)}
                  tabIndex={-1}
                >
                  {showPassword ? (
                    <EyeOff className="w-5 h-5" />
                  ) : (
                    <Eye className="w-5 h-5" />
                  )}
                </button>
              </div>

              {/* ------------------ Submit Button ------------------ */}
              <Button
                type="submit"
                variant="purple"
                fullWidth
                disabled={isLoading}
              >
                Log In
              </Button>

              {/* -------------------- or -------------------- */}
              <div className="relative my-6">
                <div className="absolute inset-0 flex items-center">
                  <div className="w-full border-t border-gray-300"></div>
                </div>
                <div className="relative flex justify-center text-sm">
                  <span className="px-4 bg-white text-gray-500">or</span>
                </div>
              </div>

              {/* ------------------ Register Link ------------------ */}
              <div className="text-center">
                <p>Don't have an account ?{"  "}</p>
                <Link
                  href="/auth/register"
                  className="font-semibold text-text-blue hover:text-text-pink transition-colors"
                >
                  Sign up
                </Link>
              </div>
            </form>

            {/* ============== Demo Credentials to connect easily ============= */}
            <div className="mt-6 p-4 bg-background-yellow-light border-2 border-border-black rounded-lg">
              <p className="text-xs font-semibold mb-2">Demo Credentials:</p>
              <div className="space-y-1 text-xs text-gray-600">
                <p>Admin: admin@etnair.com</p>
                <p>Password: Password123!</p>
              </div>
            </div>
          </CardContent>
        </Card>
      </Container>
    </main>
  );
}
