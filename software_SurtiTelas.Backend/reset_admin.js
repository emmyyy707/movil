const bcrypt = require('bcryptjs');
const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function reset() {
  const hash = await bcrypt.hash('SurtiTelas2025*', 12);
  await prisma.user.update({
    where: { email: 'admin@surtitelas.com' },
    data: { passwordHash: hash }
  });
  console.log('Password reset successful');
  await prisma.$disconnect();
}

reset().catch(e => {
  console.error(e);
  process.exit(1);
});
