"use client";

import React, { useState } from "react";

import { useRouter, usePathname } from "next/navigation";

import { useAuth } from '@/components/hooks/useAuth';

import { Menu, X, User, Calendar, Home, Building, MessageSquare, BarChart3, Power } from 'lucide-react';
import { Button } from '@/components/ui/Button';
import { Avatar } from '@/components/ui/Avatar';
import { Logo } from '@/components/ui/Logo';

import { SearchBar } from '@/components/features/SearchBar';
import { UserDropdown } from '@/components/features/UserDropdown';
import { menuItems } from '@/components/features/ProfileSidebar';

export interface HeaderProps {
  user?: {
    id: number;
    name: string;
    avatar?: string;
    isHost: boolean;
  } | null;
  onSearch?: (query: string) => void;
  showSearch?: boolean;
}

export const Header: React.FC<HeaderProps> = ({
  user,
  onSearch,
  showSearch = true,
}) => {
  const router = useRouter();
  const pathname = usePathname();
  const [isMobileMenuOpen, setIsMobileMenuOpen] = useState(false);

    const isOnHostPages = pathname?.startsWith('/host');

    const { logout } = useAuth();

  const getHostButtonConfig = () => {
    if (!user?.isHost) {
      return {
        text: "Become a Host",
        destination: "/host/properties",
        disabled: false, // Autoriser l'accès - le backend activera isHost automatiquement
        variant: "purple" as const,
      };
    }

    if (isOnHostPages) {
      return {
        text: "Switch to Guest",
        destination: "/",
        disabled: false,
        variant: "outline" as const,
      };
    }

    return {
      text: "Switch to Host",
      destination: "/host",
      disabled: false,
      variant: "purple" as const,
    };
  };

    const hostButtonConfig = getHostButtonConfig();

    // Host menu items
    const hostMenuItems = [
        {
            label: 'Dashboard',
            icon: <Home className='w-4 h-4' />,
            path: '/host'
        },
        {
            label: 'My Properties',
            icon: <Building className='w-4 h-4' />,
            path: '/host/properties'
        },
        {
            label: 'Pending Requests',
            icon: <Calendar className='w-4 h-4' />,
            path: '/host/bookings/pending'
        },
        {
            label: 'Confirmed Bookings',
            icon: <MessageSquare className='w-4 h-4' />,
            path: '/host/bookings/confirmed'
        },
        {
            label: 'Past Bookings',
            icon: <BarChart3 className='w-4 h-4' />,
            path: '/host/bookings/past'
        }
    ];

    const handleNavigate = (path: string) => {
        router.push(path);
        setIsMobileMenuOpen(false);
    };

    const handleLogout = () => {
        logout();
        setIsMobileMenuOpen(false);
    };    

  return (
    <header className="sticky top-0 z-50 bg-white border-b-2 border-border-black">
      <div className="container mx-auto px-4">
        {/* ===================== Desktop ========================= */}
        <div className="hidden desktop:flex items-center justify-between h-16 gap-4">
          <Logo size="lg" />

          {/* Search Bar */}
          {showSearch && (
            <div className="flex-1 max-w-md">
              <SearchBar onSearch={onSearch} fullWidth />
            </div>
          )}

          {/* User Actions */}
          <div className="flex items-center gap-4">
            {user ? (
              <>
                <Button
                  variant={hostButtonConfig.variant}
                  size="sm"
                  onClick={() => router.push(hostButtonConfig.destination)}
                  disabled={hostButtonConfig.disabled}
                >
                  {hostButtonConfig.text}
                </Button>

                <UserDropdown user={user} />
              </>
            ) : (
              <>
                <Button
                  variant="ghost"
                  size="sm"
                  onClick={() => router.push("/auth/login")}
                >
                  Log In
                </Button>
                <Button
                  variant="purple"
                  size="sm"
                  onClick={() => router.push("/auth/register")}
                >
                  Sign Up
                </Button>
              </>
            )}
          </div>
        </div>

        {/* ===================== Mobile/Tablet ========================= */}
        <div className="desktop:hidden flex items-center justify-between h-14">
          <Logo size="md" showText href="/" />

                    <div className='flex items-center gap-6'>
                        {user && (
                            <div className='pointer-events-none'>
                                <UserDropdown
                                    user={user}
                                />
                            </div>
                        )}

            <Button
              variant="icon"
              size="sm"
              onClick={() => setIsMobileMenuOpen(!isMobileMenuOpen)}
            >
              {isMobileMenuOpen ? (
                <X className="w-5 h-5" />
              ) : (
                <Menu className="w-5 h-5" />
              )}
            </Button>
          </div>
        </div>

                {/* ---------------- Mobile Menu ---------------- */}
                {isMobileMenuOpen && (
                    <div className='desktop:hidden py-4 border-t border-gray-200 animate-slide-down'>
                        {/* Search Bar - Conditional */}
                        {showSearch && (
                            <div className='mb-4'>
                                <SearchBar onSearch={onSearch} fullWidth />
                            </div>
                        )}
                        
                        <nav className='space-y-2'>
                          {!user ? (
                            <>
                                <Button 
                                    variant='outline' fullWidth onClick={() => router.push('/auth/login')}
                                >
                                    Log In
                                </Button>
                                <Button 
                                    variant='purple' fullWidth onClick={() => router.push('/auth/register')}
                                >
                                    Sign Up
                                </Button>
                            </>
                          ) : (
                            <>
                                {/* Guest/Host Menu Items */}
                                {isOnHostPages ? (
                                    // Host Menu
                                    <>
                                        {hostMenuItems.map((item) => (
                                            <button
                                                key={item.path}
                                                onClick={() => handleNavigate(item.path)}
                                                className='w-full flex items-center gap-3 px-4 py-3 text-sm text-left hover:bg-background-blue-gray-light transition-colors rounded-lg'
                                            >
                                                {item.icon}
                                                <span>{item.label}</span>
                                            </button>
                                        ))}
                                    </>
                                ) : (
                                    // Guest Menu (Profile items)
                                    <>
                                        {menuItems.filter(item => !item.subItems).map((item) => (
                                            <button
                                                key={item.path}
                                                onClick={() => handleNavigate(item.path)}
                                                className='w-full flex items-center gap-3 px-4 py-3 text-sm text-left hover:bg-background-blue-gray-light transition-colors rounded-lg'
                                            >
                                                {item.icon}
                                                <span>{item.label}</span>
                                            </button>
                                        ))}
                                    </>
                                )}

                                {/* Separator */}
                                <div className='border-t border-gray-200 my-2'></div>

                                {/* Switch Button */}
                                <Button 
                                    variant={hostButtonConfig.variant}
                                    fullWidth 
                                    onClick={() => {
                                        router.push(hostButtonConfig.destination);
                                        setIsMobileMenuOpen(false);
                                    }}
                                    disabled={hostButtonConfig.disabled}
                                >
                                    {hostButtonConfig.text}
                                </Button>

                                {/* Logout Button */}
                                <button
                                    onClick={handleLogout}
                                    className='w-full flex items-center gap-3 px-4 py-3 text-sm text-left text-red-600 hover:bg-red-50 transition-colors rounded-lg'
                                >
                                    <Power className='w-4 h-4' />
                                    <span>Log Out</span>
                                </button>                                
                            </>
                          )}
                        </nav>
                    </div>
                )}
            </div>
        </header>
    );
}