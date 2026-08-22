import { PrismaClient } from '@prisma/client';
import bcrypt from 'bcryptjs';

const prisma = new PrismaClient();

async function main() {
  const asesorHash = await bcrypt.hash('asesor123', 12);
  const domiciliarioHash = await bcrypt.hash('domiciliario123', 12);

  await prisma.user.upsert({
    where: { email: 'asesor@surtitelas.com' },
    update: { passwordHash: asesorHash, nombre: 'Ana Asesor', role: 'ASESOR', estado: 'ACTIVO' },
    create: {
      id: 'asesor-001',
      email: 'asesor@surtitelas.com',
      passwordHash: asesorHash,
      nombre: 'Ana Asesor',
      role: 'ASESOR',
      estado: 'ACTIVO',
    },
  });

  await prisma.user.upsert({
    where: { email: 'domiciliario@surtitelas.com' },
    update: { passwordHash: domiciliarioHash, nombre: 'María Repartidor', role: 'DOMICILIARIO', estado: 'ACTIVO' },
    create: {
      id: 'domiciliario-001',
      email: 'domiciliario@surtitelas.com',
      passwordHash: domiciliarioHash,
      nombre: 'María Repartidor',
      role: 'DOMICILIARIO',
      estado: 'ACTIVO',
    },
  });

  console.log('Usuarios creados/actualizados correctamente');
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
