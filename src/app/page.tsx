import { Button } from "@/components/ui/button";
import Link from "next/link";

export default function Home() {
  return (
    <div className="flex-1">
      <main>
        <div className="max-w-3x mx-auto min-h-screen flex flex-col justify-center text-center gap-4">
          <h1 className="text-6xl">
            surpass
          </h1>
          <p>
            Simple exam score management system
          </p>
          <div>
            <Button asChild size="lg">
              <Link href="/dashboard">Get Started</Link>
            </Button>
          </div>
        </div>
      </main>
      <footer>
        <div className="text-center m-2">
          copyright 2025 | Built with ❤️ by Nkrumah Sarpong
        </div>
      </footer>
    </div>

  );
}
