'use client';

import { useRef, useState, useEffect } from 'react';
import { useRouter } from 'next/navigation';
import { useAuth } from '@/components/hooks/useAuth';
import { Avatar } from '@/components/ui/Avatar';
import { menuItems } from '@/components/features/ProfileSidebar';
import { User, Calendar, Settings, Power, Heart, Star } from 'lucide-react';

export interface UserDropdownProps {
    user: {
        id: number;
        name: string;
        avatar?: string;
        isHost: boolean;
    };
}

export function UserDropdown({ user }: UserDropdownProps) {
    const [isOpen, setIsOpen] = useState(false);
    const [showSettings, setShowSettings] = useState(false);
    const dropdownRef = useRef<HTMLDivElement>(null);
    const router = useRouter();
    const { logout } = useAuth();

    useEffect(() => {
        function handleClickOutside(event: MouseEvent) {
            if (dropdownRef.current && !dropdownRef.current.contains(event.target as Node)) {
                setIsOpen(false);
            }
        };

        document.addEventListener('mousedown', handleClickOutside);
        return () => {
            document.removeEventListener('mousedown', handleClickOutside);
        };
    }, []);

    function handleNavigation(path: string) {
        router.push(path);
        setIsOpen(false);
        setShowSettings(false);
    };

    function handleLogout() {        
        
            console.log("Logging out...");
            logout();
            setIsOpen(false);        
        
    };

    return (
        <div className="relative" ref={dropdownRef}>
            <button
                onClick={() => setIsOpen(!isOpen)}
                className="flex items-center gap-2 hover:opacity-80 transition-opacity"
            >
                <Avatar
                    src={user.avatar}
                    alt={user.name}
                    size="md"
                    status="online"
                />
            </button>

            {isOpen && (
                <div className="absolute right-0 mt-2 w-64 bg-white border-2 border-border-black rounded-lg shadow-lg overflow-hidden z-50">
                    {/* --------- User Info ----------- */}
                    <div className="px-4 py-3 border-b border-gray-200">
                        <p className='font-yaldevi text-sm'>{user.name}</p>
                        <p className='text-xs text-gray-500'>{user.isHost ? 'Host' : 'Guest'}</p>
                    </div>
                    
                    {/* --------- Menu Items ----------- */}
                    <div className='py-2'>
                        {/* About Me */}
                        <button
                            onClick={() => handleNavigation(`${menuItems[0].path}`)}
                            className='w-full flex items-center gap-3 px-4 py-2 text-sm text-left hover:bg-background-blue-gray-light transition-colors'
                        >
                            <User className='w-4 h-4' />
                            <span>{menuItems[0].label}</span>
                        </button>

                        {/* My Bookings */}
                        <button
                            onClick={() => handleNavigation(`${menuItems[1].path}`)}
                            className='w-full flex items-center gap-3 px-4 py-2 text-sm text-left hover:bg-background-blue-gray-light transition-colors'
                        >
                            <Calendar className='w-4 h-4' />
                            <span>{menuItems[1].label}</span>
                        </button>

                        {/* My Favorites */}
                        <button
                            onClick={() => handleNavigation(`${menuItems[2].path}`)}
                            className='w-full flex items-center gap-3 px-4 py-2 text-sm text-left hover:bg-background-blue-gray-light transition-colors'
                        >
                            <Heart className='w-4 h-4' />
                            <span>{menuItems[2].label}</span>
                        </button>

                        {/* My Reviews */}
                        <button
                            onClick={() => handleNavigation(`${menuItems[3].path}`)}
                            className='w-full flex items-center gap-3 px-4 py-2 text-sm text-left hover:bg-background-blue-gray-light transition-colors'
                        >
                            <Star className='w-4 h-4' />
                            <span>{menuItems[3].label}</span>
                        </button>

                        {/* Settings */}
                        <button
                            onClick={() => handleNavigation(`${menuItems[4].path}`)}
                            className='w-full flex items-center gap-3 px-4 py-2 text-sm text-left hover:bg-background-blue-gray-light transition-colors'
                        >
                            <Settings className='w-4 h-4' />
                            <span>{menuItems[4].label}</span>
                        </button>

                        <div className='border-t border-gray-200 my-2'></div>

                        {/* Logout */}
                        <button
                            onClick={handleLogout}
                            className='w-full flex items-center gap-3 px-4 py-2 text-sm text-left text-red-600 hover:bg-red-50 transition-colors'
                        >
                            <Power className='w-4 h-4' />
                            <span>Log Out</span>
                        </button>
                    </div>
                </div>
            )}
        </div>
    );
}