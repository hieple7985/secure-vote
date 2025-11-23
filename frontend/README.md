# SecureVote Frontend

React + TypeScript frontend for SecureVote decentralized voting platform.

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ and npm
- Sui wallet (Nautilus recommended)

### Installation

```bash
# Install dependencies
npm install

# Start development server
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

## 📁 Project Structure

```
src/
├── components/          # Reusable UI components
│   └── Layout.tsx      # Main layout with header/footer
├── pages/              # Page components
│   ├── HomePage.tsx    # Landing page
│   ├── ElectionPage.tsx # Election details & voting
│   ├── CreateElectionPage.tsx # Create new election
│   ├── ResultsPage.tsx # Election results
│   └── MyVotesPage.tsx # User's voting history
├── App.tsx             # Main app with routing
├── main.tsx            # App entry point
└── index.css           # Global styles
```

## 🛠️ Tech Stack

- **React 18** - UI framework
- **TypeScript** - Type safety
- **Vite** - Build tool
- **Tailwind CSS** - Styling
- **React Router** - Navigation
- **@mysten/dapp-kit** - Sui wallet integration
- **@mysten/sui.js** - Sui blockchain SDK
- **Lucide React** - Icons

## 🔧 Available Scripts

```bash
# Development
npm run dev          # Start dev server

# Production
npm run build        # Build for production
npm run preview      # Preview production build

# Code Quality
npm run lint         # Run ESLint
```

## 🔌 Sui Integration

### Connect Wallet

```typescript
import { ConnectButton } from '@mysten/dapp-kit'

<ConnectButton />
```

### Use Wallet State

```typescript
import { useCurrentAccount } from '@mysten/dapp-kit'

const account = useCurrentAccount()
```

### Execute Transaction

```typescript
import { useSignAndExecuteTransactionBlock } from '@mysten/dapp-kit'
import { TransactionBlock } from '@mysten/sui.js/transactions'

const { mutate: signAndExecute } = useSignAndExecuteTransactionBlock()

const tx = new TransactionBlock()
tx.moveCall({
  target: `${PACKAGE_ID}::election::create_election`,
  arguments: [/* ... */],
})

signAndExecute({
  transactionBlock: tx,
})
```

## 🎨 Styling

Using Tailwind CSS with custom theme:

```javascript
// tailwind.config.js
colors: {
  primary: { /* blue shades */ },
  secondary: { /* purple shades */ },
}
```

## 📦 Environment Variables

Create `.env` file:

```env
VITE_SUI_NETWORK=testnet
VITE_PACKAGE_ID=0x...
```

## 🚢 Deployment

### Vercel

```bash
npm run build
vercel --prod
```

### Netlify

```bash
npm run build
netlify deploy --prod --dir=dist
```

## 🔐 Security Notes

- Never commit private keys
- Use environment variables for sensitive data
- Wallet connection handled by @mysten/dapp-kit
- All transactions require user approval

## 📚 Resources

- [Sui Documentation](https://docs.sui.io/)
- [dApp Kit Docs](https://sdk.mystenlabs.com/dapp-kit)
- [React Documentation](https://react.dev/)
- [Tailwind CSS](https://tailwindcss.com/)

## 🐛 Troubleshooting

**Wallet not connecting:**
- Ensure Nautilus wallet extension is installed
- Check browser console for errors
- Try refreshing the page

**Build errors:**
- Delete `node_modules` and `package-lock.json`
- Run `npm install` again
- Check Node.js version (18+)

**Styling not working:**
- Ensure Tailwind CSS is properly configured
- Check `postcss.config.js` exists
- Restart dev server

## 📄 License

MIT License - See LICENSE file for details
