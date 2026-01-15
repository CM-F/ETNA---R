'use client';

import React, { useState} from "react";
import { useRouter } from "next/navigation";
import { Search } from "lucide-react";
import { Input } from "@/components/ui/Input"
import { Button } from "@/components/ui/Button"

export interface SearchBarProps {
    defaultValue?: string,
    placeholder?: string,
    onSearch?: (query: string) => void,
    fullWidth?: boolean,
    showButton?: boolean
}

export const SearchBar: React.FC<SearchBarProps> = ({
    defaultValue = '',
    placeholder = 'Search a place ...',
    onSearch,
    fullWidth = false,
    showButton = false
    
}) => {
    const router = useRouter();
    const [searchQuery, setSearchQuery] = useState(defaultValue);
    
    const handleSubmit = (e: React.FormEvent) => {
        e.preventDefault();

        if (onSearch) {
            onSearch(searchQuery);
        } else {
            router.push(`/properties?search=${encodeURIComponent(searchQuery)}`);
        }
    };

    return (
        <form onSubmit={handleSubmit} className={`flex gap-2 ${fullWidth ? 'w-full' : 'max-w-md'}`}>
            <div className="relative flex-1">
                <Input
                    type="text"
                    placeholder={placeholder}
                    value={searchQuery}
                    onChange={(e) => setSearchQuery(e.target.value)}
                    className="pr-10"
                    fullWidth={fullWidth === true}
                />

                {!showButton && (
                    <button
                        type="submit"
                        className="absolute right-3 top-1/2 -translate-y-1/2 text-text-blue hover:text-text-pink transition-colors"
                        aria-label="Search"
                    >
                        <Search className="w-5 h-5" />
                    </button>
                )}
            </div>
            
            {showButton && (
                <Button 
                    type="submit" 
                    variant="purple"
                    className="shrink-0"
                >
                    <Search className="w-5 h-5" />
                </Button>
            )}
        </form>
    )
}