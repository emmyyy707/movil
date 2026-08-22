import { PrismaClient } from '@prisma/client';
import bcrypt from 'bcryptjs';

const prisma = new PrismaClient();

async function main() {
  const asesorHash = await bcrypt.hash('asesor123', 12);
  const domiciliarioHash = await bcrypt.hash('domiciliario123', 12);
  const adminHash = await bcrypt.hash('SurtiTelas2025*', 12);

  await prisma.user.update({
    where: { email: 'asesor@surtitelas.com' },
    data: { passwordHash: asesorHash },
  });

  await prisma.user.update({
    where: { email: 'domiciliario@surtitelas.com' },
    data: { passwordHash: domiciliarioHash },
  });

  await prisma.user.update({
    where: { email: 'admin@surtitelas.com' },
    data: { passwordHash: adminHash },
  });

  console.log('Passwords updated successfully');
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
