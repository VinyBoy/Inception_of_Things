Inception of things

1 - Architecture du projet 

                  MACHINE PHYSIQUE
                Vagrant / VirtualBox
                         │
              Réseau 192.168.56.0/24
                         │
           ┌─────────────┴─────────────┐
           │                           │
   ┌───────▼──────────┐       ┌────────▼─────────┐
   │ Server (S)       │       │ ServerWorker(SW)│
   │                  │       │                  │
   │ 192.168.56.110   │◄──────┤ 192.168.56.111   │
   │                  │ 6443  │                  │
   │ K3s Server       │       │ K3s Agent        │
   │ Control Plane    │       │ Worker Node      │
   │                  │       │                  │
   │ 1 vCPU           │       │ 1 vCPU           │
   │ 1024 MB RAM      │       │ 1024 MB RAM      │
   └──────────────────┘       └──────────────────┘

Architecture de virtualisation


                 Vagrant
                 │
         vagrant-libvirt
                 │
              Libvirt ◄──── Cockpit / virsh / virt-manager
                 │
               QEMU
                 │
                KVM
                 │
            Linux Kernel
                 │
          Matériel physique