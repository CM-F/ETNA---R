'use client';

import React, { useState, useEffect } from 'react';
import { useRouter, usePathname } from 'next/navigation';
import { Home, Calendar, LayoutDashboard, ChevronRight, Power } from 'lucide-react';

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

export const hostMenuItems: MenuItem[] = [
    {
        id: 'dashboard',
        label: 'Dashboard',
        icon: <LayoutDashboard className='w-5 h-5' />,
        path: '/host'
    },
    {
        id: 'properties',
        label: 'My Properties',
        icon: <Home className='w-5 h-5' />,
        path: '/host/properties'
    },
    {
        id: 'bookings',
        label: 'Bookings',
        icon: <Calendar className='w-5 h-5' />,
        path: '/host/bookings',
        subItems: [
            { id: 'pending', label: 'Pending requests', path: '/host/bookings/pending' },
            { id: 'confirmed', label: 'Confirmed', path: '/host/bookings/confirmed' },
            { id: 'past', label: 'Past bookings', path: '/host/bookings/past' }
        ],
    },
];

// ================================================== Host Sidebar Component
export interface HostSidebarProps {
    onLogout?: () => void;
}

export const HostSidebar: React.FC<HostSidebarProps> = ({ onLogout }) => {
    const router = useRouter();
    const pathname = usePathname();
    const [expandedItems, setExpandedItems] = useState<string[]>([]);

    // ---------------------------------------------------------- Expand relevant items on path change
    useEffect(() => {
        const itemsToExpand: string[] = [];
        
        hostMenuItems.forEach(item => {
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
                <h1 className='font-Yaldevi text-4xl font-thin mb-8 px-3 desktop:text-left text-center'>Host Panel</h1>
                
                {/* Navigation - Hidden on mobile */}
                <nav className='hidden desktop:block space-y-1'>
                    {hostMenuItems.map(item => {
                        const isExpanded = expandedItems.includes(item.id);
                        const hasSubItems = item.subItems && item.subItems.length > 0;
                        const isItemActive = isActive(item.path) || isSubItemActive(item.subItems);

                        return (
                            <div key={item.id}>
                                {/* ------------------------------------------------------------ Item Highlight */}
                                <button 
                                    onClick={() => {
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
                                        {item.icon}
                                        <span>{item.label}</span>
                                    </div>

                                    {hasSubItems && (
                                        <ChevronRight 
                                            className={`w-4 h-4 tablet:w-3 tablet:h-3 text-gray-400 transition-transform ${
                                                isExpanded ? 'rotate-90' : ''
                                            }`}
                                        />
                                    )}                    
                                </button>
                                
                                {/* ---------------------------------------------------------- Sub Items */}
                                {hasSubItems && isExpanded && (
                                    <div className='ml-9 tablet:ml-7 mt-1 space-y-1'>
                                        {item.subItems!.map(subItem => {
                                            const isSubActive = pathname.startsWith(subItem.path.split('?')[0]);
                                            
                                            return (
                                                <button
                                                    key={subItem.id}
                                                    onClick={() => router.push(subItem.path)}
                                                    className={`
                                                        w-full text-left px-4 tablet:px-3 py-2 tablet:py-1.5 rounded-lg
                                                        text-sm transition-colors
                                                        ${
                                                            isSubActive
                                                            ? 'bg-blue-50 text-text-pink font-medium'
                                                            : 'text-gray-600 hover:bg-blue-300 hover:text-text-pink'
                                                        }
                                                    `}
                                                >
                                                    {subItem.label}
                                                </button>
                                            );
                                        })}
                                    </div>
                                )}
                            </div>
                        );
                    })}
                </nav>  

                {/* Divider - Hidden on mobile */}
                <div className='hidden desktop:block border-t border-gray-200 my-2'></div>

                {/* Logout Button - Hidden on mobile */}
                <button
                    onClick={onLogout}
                    className='hidden desktop:flex w-full items-center gap-3 p-3 rounded-lg text-red-600 hover:bg-red-50 border-2 border-transparent hover:border-red-200 transition-all duration-200 font-medium'
                >
                    <Power className='w-5 h-5' />
                    <span>Log Out</span>
                </button>
            </div>
        </div>
    );
}