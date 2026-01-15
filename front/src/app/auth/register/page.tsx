// FICHIER: app/auth/register/page.tsx
// URL: http://localhost:3001/auth/register
// FONCTION: Page d'inscription (créer un nouveau compte)
// ROUTE API: POST /auth/register

"use client";

// ==================== IMPORTS ====================

// React
import React, { useState } from "react"; // useState = gérer l'état du formulaire

// Next.js
import { useRouter } from "next/navigation"; // useRouter = pour rediriger après inscription
import Link from "next/link"; // Link = navigation sans rechargement

// Composants UI
import { Container } from "@/components/layout/Container";
import { Button } from "@/components/ui/Button";
import { Input } from "@/components/ui/Input";
import { Logo } from "@/components/ui/Logo";
import { Card, CardContent, CardHeader } from "@/components/ui/Card";

// Service API
import { authService } from "@/lib/api/auth";

// Icônes
import { Eye, EyeOff } from "lucide-react";

// ==================== COMPOSANT ====================

export default function RegisterPage() {
  // ==================== 1. ROUTER (pour redirection)
  const router = useRouter();

  // ==================== 2. STATES (variables qui peuvent changer)

  // showPassword : Afficher/cacher le mot de passe (true/false)
  const [showPassword, setShowPassword] = useState(false);
  const [showConfirmPassword, setShowConfirmPassword] = useState(false);

  // isLoading : Pendant l'appel API, on affiche "Loading..." (true/false)
  const [isLoading, setIsLoading] = useState(false);

  // formData : Les données du formulaire (email, password, firstName, etc.)
  const [formData, setFormData] = useState({
    email: "",
    password: "",
    confirmPassword: "",
    firstName: "",
    lastName: "",
    phoneNumber: "",
  });

  // errors : Les messages d'erreur pour chaque champ
  const [errors, setErrors] = useState({
    email: "",
    password: "",
    confirmPassword: "",
    firstName: "",
    lastName: "",
    phoneNumber: "",
    general: "",
  });

  // ==================== 3. FONCTIONS ====================

  // Fonction pour valider l'email (format: test@example.com)
  const validateEmail = (email: string): boolean => {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return emailRegex.test(email);
  };

  // Fonction pour valider le mot de passe (8 chars min + complexité)
  const validatePassword = (
    password: string
  ): { valid: boolean; message: string } => {
    if (password.length < 8) {
      return {
        valid: false,
        message: "Password must be at least 8 characters.",
      };
    }
    if (!/[A-Z]/.test(password)) {
      return {
        valid: false,
        message: "Password must contain at least one uppercase letter.",
      };
    }
    if (!/[a-z]/.test(password)) {
      return {
        valid: false,
        message: "Password must contain at least one lowercase letter.",
      };
    }
    if (!/[0-9]/.test(password)) {
      return {
        valid: false,
        message: "Password must contain at least one digit.",
      };
    }
    if (!/[!@#$%^&*(),.?":{}|<>]/.test(password)) {
      return {
        valid: false,
        message: "Password must contain at least one special character.",
      };
    }
    return { valid: true, message: "" };
  };

  // Fonction pour valider le téléphone (10 chiffres)
  const validatePhone = (phone: string): boolean => {
    const phoneRegex = /^[0-9]{10}$/;
    return phoneRegex.test(phone.replace(/\s/g, ""));
  };

  // Fonction appelée quand on soumet le formulaire
  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault(); // Empêcher le rechargement de la page
    setErrors({
      email: "",
      password: "",
      confirmPassword: "",
      firstName: "",
      lastName: "",
      phoneNumber: "",
      general: "",
    });

    // ==================== VALIDATION CLIENT ====================

    let hasError = false;
    const newErrors = {
      email: "",
      password: "",
      confirmPassword: "",
      firstName: "",
      lastName: "",
      phoneNumber: "",
      general: "",
    };

    // Vérifier firstName
    if (!formData.firstName) {
      newErrors.firstName = "First name is required.";
      hasError = true;
    }

    // Vérifier lastName
    if (!formData.lastName) {
      newErrors.lastName = "Last name is required.";
      hasError = true;
    }

    // Vérifier email
    if (!formData.email) {
      newErrors.email = "Email is required.";
      hasError = true;
    } else if (!validateEmail(formData.email)) {
      newErrors.email = "Please insert a valid email.";
      hasError = true;
    }

    // Vérifier password (8 chars min + complexité)
    if (!formData.password) {
      newErrors.password = "Password is required.";
      hasError = true;
    } else {
      const passwordValidation = validatePassword(formData.password);
      if (!passwordValidation.valid) {
        newErrors.password = passwordValidation.message;
        hasError = true;
      }
    }

    // Vérifier confirmPassword
    if (!formData.confirmPassword) {
      newErrors.confirmPassword = "Please confirm your password.";
      hasError = true;
    } else if (formData.password !== formData.confirmPassword) {
      newErrors.confirmPassword = "Passwords do not match.";
      hasError = true;
    }

    // Vérifier phoneNumber (optionnel, mais si rempli doit être valide)
    if (formData.phoneNumber && !validatePhone(formData.phoneNumber)) {
      newErrors.phoneNumber = "Phone number must be 10 digits.";
      hasError = true;
    }

    // Si erreur de validation, on affiche et on arrête
    if (hasError) {
      setErrors(newErrors);
      return;
    }

    // ==================== APPEL API ====================

    setIsLoading(true);

    try {
      // ÉTAPE IMPORTANTE : Appel au backend via authService
      console.log("Tentative d'inscription...");
      console.log("Email:", formData.email);
      console.log("Nom:", formData.firstName, formData.lastName);

      // Appel à authService.register() qui appelle POST /auth/register
      const response = await authService.register({
        email: formData.email,
        password: formData.password,
        firstName: formData.firstName,
        lastName: formData.lastName,
        ...(formData.phoneNumber && { phoneNumber: formData.phoneNumber }), // Optionnel
      });

      console.log("Inscription réussie:", response.user);

      // Redirection vers la homepage après inscription
      router.push("/");
    } catch (error: any) {
      // Si erreur, on affiche le message
      console.error("Register error:", error);
      setErrors({
        email: "",
        password: "",
        firstName: "",
        confirmPassword: "",
        lastName: "",
        phoneNumber: "",
        general: error.message || "Registration failed.",
      });
    } finally {
      setIsLoading(false); // Cacher "Loading..."
    }
  };

  // ==================== 4. RENDER (affichage) ====================

  return (
    <div className="min-h-screen flex items-center justify-center bg-background-pink px-4">
      <Container>
        <div className="max-w-md w-full mx-auto">
          {/* Logo */}
          <div className="flex justify-center mb-8">
            <Logo size="lg" />
          </div>

          {/* Card principale */}
          <Card variant="default">
            <CardHeader>
              <h1 className="font-yrsa text-3xl font-bold text-center mb-2">
                Create Account
              </h1>
              <p className="text-center text-text-blue">Join ETNAir today!</p>
            </CardHeader>

            <CardContent>
              {/* Formulaire */}
              <form onSubmit={handleSubmit} className="space-y-4">
                {/* Champ First Name */}
                <Input
                  type="text"
                  placeholder="First Name"
                  value={formData.firstName}
                  onChange={(e) =>
                    setFormData({ ...formData, firstName: e.target.value })
                  }
                  error={errors.firstName}
                  disabled={isLoading}
                  className="w-full"
                />

                {/* Champ Last Name */}
                <Input
                  type="text"
                  placeholder="Last Name"
                  value={formData.lastName}
                  onChange={(e) =>
                    setFormData({ ...formData, lastName: e.target.value })
                  }
                  error={errors.lastName}
                  disabled={isLoading}
                  className="w-full"
                />

                {/* Champ Email */}
                <Input
                  type="email"
                  placeholder="Email"
                  value={formData.email}
                  onChange={(e) =>
                    setFormData({ ...formData, email: e.target.value })
                  }
                  error={errors.email}
                  disabled={isLoading}
                  className="w-full"
                />

                {/* Champ Phone Number */}
                <Input
                  type="tel"
                  placeholder="Phone Number"
                  value={formData.phoneNumber}
                  onChange={(e) =>
                    setFormData({ ...formData, phoneNumber: e.target.value })
                  }
                  error={errors.phoneNumber}
                  disabled={isLoading}
                  className="w-full"
                />

                {/* Champ Password */}
                <div className="relative">
                  <Input
                    type={showPassword ? "text" : "password"}
                    placeholder="Password"
                    value={formData.password}
                    onChange={(e) =>
                      setFormData({ ...formData, password: e.target.value })
                    }
                    error={errors.password}
                    disabled={isLoading}
                    className="w-full pr-12"
                  />
                  <button
                    type="button"
                    onClick={() => setShowPassword(!showPassword)}
                    className="absolute right-3 top-3 text-text-blue hover:text-text-dark transition-colors"
                    disabled={isLoading}
                  >
                    {showPassword ? <EyeOff size={20} /> : <Eye size={20} />}
                  </button>
                </div>

                {/* Champ Confirm Password */}
                <div className="relative">
                  <Input
                    type={showConfirmPassword ? "text" : "password"}
                    placeholder="Confirm Password"
                    value={formData.confirmPassword}
                    onChange={(e) =>
                      setFormData({ ...formData, confirmPassword: e.target.value })
                    }
                    error={errors.confirmPassword}
                    disabled={isLoading}
                    className="w-full pr-12"
                  />
                  <button
                    type="button"
                    onClick={() => setShowConfirmPassword(!showConfirmPassword)}
                    className="absolute right-3 top-3 text-text-blue hover:text-text-dark transition-colors"
                    disabled={isLoading}
                  >
                    {showConfirmPassword ? <EyeOff size={20} /> : <Eye size={20} />}
                  </button>
                </div>                

                {/* Message d'erreur général */}
                {errors.general && (
                  <div className="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded">
                    {errors.general}
                  </div>
                )}

                {/* Bouton Submit */}
                <Button
                  type="submit"
                  variant="purple"
                  fullWidth
                  disabled={isLoading}
                >
                  {isLoading ? "Creating account..." : "Sign Up"}
                </Button>
              </form>

              {/* Lien vers Login */}
              <div className="mt-6 text-center">
                <p className="text-text-blue">
                  Already have an account?{" "}
                </p>
                  <Link
                    href="/auth/login"
                    className="text-purple-600 hover:underline font-semibold"
                  >
                    Log in
                  </Link>
              </div>
            </CardContent>
          </Card>
        </div>
      </Container>
    </div>
  );
}
