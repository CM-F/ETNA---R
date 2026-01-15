'use client';

import { useState, useEffect } from 'react';
import { usePathname, useRouter } from 'next/navigation';
import { ChevronRight, User, Calendar, Settings, Power, Heart, Star } from 'lucide-react';


// ================================================== Menu Items Definition
interface MenuItem {
    id: string;
    label: string;
    icon: React.ReactNode;
    path?: string;
    subItems?: {
        id: string;
        label: string;
        path: string;
    }[];
}

export const menuItems: MenuItem[] = [
    {
        id: 'about',
        label: 'About Me',
        icon: <User className='w-5 h-5' />,
        path: '/profile'
    },
    {  
        id: 'favorites',
        label: 'My Favorites',
        icon: <Heart className='w-5 h-5' />,
        path: '/profile/favorites'
    },
    {
        id: 'reviews',
        label: 'My Reviews',
        icon: <Star className='w-5 h-5' />,
        path: '/profile/reviews'
    },    
    {
        id: 'bookings',
        label: 'My Bookings',
        icon: <Calendar className='w-5 h-5' />,
        path: '/profile/bookings'
    },
    {
        id: 'settings',
        label: 'Account settings',
        icon: <Settings className='w-5 h-5' />,
        path: '/profile/settings',
        subItems: [
            { id: 'personal', label: 'Personal informations', path: '/profile/settings/personal' },
            { id: 'preferences', label: 'Global preferences', path: '/profile/settings/preferences' },
            { id: 'payments', label: 'Payment methods', path: '/profile/settings/payments' },
            { id: 'security', label: 'Security', path: '/profile/settings/security' }
        ],
    },            
];

// ================================================== Profile Sidebar Component
export interface ProfileSidebarProps {
    onLogout?: () => void;
}

export const ProfileSidebar: React.FC<ProfileSidebarProps> = ({ onLogout }) => {
    const router = useRouter();
    const pathname = usePathname();
    const [expandedItems, setExpandedItems] = useState<string[]>([]);

    // ---------------------------------------------------------- Expand relevant items on path change
    useEffect(() => {
        const itemsToExpand: string[] = [];
        
        menuItems.forEach(item => {
            if (item.subItems) {
                const isOnSubPath = item.subItems.some(subItem => pathname === subItem.path);
                const isOnMainPath = pathname === item.path;
                
                if (isOnSubPath || isOnMainPath) {
                    itemsToExpand.push(item.id);
                }
            }
        });

        setExpandedItems(itemsToExpand);
    }, [pathname]);

    const toggleExpand = (itemId: string) => {
        setExpandedItems(prev => 
            prev.includes(itemId) ? prev.filter(id => id !== itemId) : [...prev, itemId]
        );
    };

    const isActive = (path?: string) => pathname === path;
    const isSubItemActive = (subItems?: MenuItem['subItems']) => subItems?.some(sub => pathname === sub.path);

    return (
        <div className='sticky top-35 h-fit'>
            <div className='w-full p-1'>
                <h1 className='font-Yaldevi text-4xl tablet:text-3xl font-thin mb-8 px-3'>Profile</h1>
                <nav className='space-y-1'>
                    {menuItems.map(item => {
                        const isExpanded = expandedItems.includes(item.id);
                        const hasSubItems = item.subItems && item.subItems.length > 0;
                        const isItemActive = isActive(item.path) || isSubItemActive(item.subItems);

                        return (
                            <div key={item.id}>
    {/* ------------------------------------------------------------ Item Highlight */}
                                <button onClick={() => {
                                    if (hasSubItems) {
                                        toggleExpand(item.id);
                                    } else if (item.path) {
                                        router.push(item.path);
                                    }
                                }}
                                className={`
                                    w-full flex items-center justify-between px-4 tablet:px-3 py-3 tablet:py-2 rounded-lg
                                    text-left font-sm font-medium transition-colors
                                    ${
                                        isItemActive && !hasSubItems
                                        ? 'bg-blue-100 text-text-black'
                                        : 'text-gray-700 hover:bg-blue-300 hover:text-text-pink'
                                    }
                                `}
                                >
                                    <div className='flex items-center gap-3 tablet:gap-2'>
                                        <span className={isItemActive && !hasSubItems ? 'text-text-pink' : 'text-gray-400'}>
                                            {item.icon}
                                        </span>
                                        {item.label}
                                    </div>

                                    {hasSubItems && (
                                        <ChevronRight className={`w-4 h-4 tablet:w-3 tablet:h-3 text-gray-400 transition-transform ${
                                            isExpanded ? 'rotate-90' : ''
                                        }`}/>
                                    )}                    
                                </button>
                                
    {/* ---------------------------------------------------------- Sub Items */}
                                {hasSubItems && isExpanded && (
                                    <div className='ml-9 tablet:ml-7 space-y-1'>
                                        {item.subItems!.map(subItem => (
                                            <button
                                                key={subItem.id}
                                                onClick={() => router.push(subItem.path)}
                                                className={`
                                                    w-full text-left px-4 tablet:px-3 py-2 tablet:py-1.5 rounded-lg text-sm
                                                    transition-colors
                                                    ${
                                                        isActive(subItem.path)
                                                        ? 'text-text-pink bg-blue-100 font-medium'
                                                        : 'text-gray-700 hover:bg-blue-300 hover:text-text-pink'
                                                    }
                                                `}
                                            >
                                                {subItem.label}
                                            </button>
                                        ))}
                                    </div>
                                    )}
                            </div>
                        );
                    })}
                </nav>  

    {/* ---------------------------------------------------------- Divider */}
                <div className='border-t border-gray-200 my-2'></div>

    {/* ---------------------------------------------------------- Logout Button */}
                <button
                    onClick={onLogout}
                    className='w-full flex items-center gap-3 p-3 rounded-lg text-red-600 hover:bg-red-50 border-2 border-transparent hover:border-red-200 transition-all duration-200 font-medium'
                >
                    <Power className='w-5 h-5' />
                    <span>Log Out</span>
                </button>
            </div>
        </div>
    );
}