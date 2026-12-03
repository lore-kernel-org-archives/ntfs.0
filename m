Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275865;
	b=E0dji7wW4gtxxQyFf9JChBtxzUJ5KMQmqeC4xFxWC2727rkXlsb+YNTsHvWEm1X4ORM4
	 3xZXG89RpkH8hW17GtmH31KYnXW1NbbL+CTMKXtBZuGbVHCIblaFbYkBSCKT63bEeIERT
	 GN77EtAFX0xsfCp901cw0qSKNxXmKK+LxBxiHjAks2bXbfCd6VfoFiAg1s7Wl7h12/pwe
	 C+UczHtWI2XghGfU52rk3JYrH7F5K7vIJNZQFS0mylQQCTOh0xHnhaNIwddOmBo/fmjA5
	 jpk3M2nFkTQHnCR3qn+o4zT/Y3K6Dvzu6Wb4IR+q/EeYkIb8AcExdLPMBnXT1ZzvvgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275865;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fUffjNBxNaC45LDvibpw2PcglB4HlMXhcVq6p7hMy5o=;
	b=Ut/pUAhmQ6mUN+lFBn4w+z9IFDTgHR8mpoNoxkJNE6aHpURnoVMmhaGFUiVzKbPjdb5M
	 zY9Tedbk6GiLU77hIO/OQMuh/qOdzoph3PWaLzY7L8o352eAeoDWJD3Zk4avBgHvf0vq1
	 8/LzLojmFOpFsOEciAIY1hI3hGvPNEyfXND0XzDKdtxzdeS37GPly3opYvOOr32eECI60
	 bPlKNMAq0T8eEXQr7YpiXXsBKJvyIZvY4q9smxhz4sTPNtE3/K7yqZ5qmJz12UN0c33Ja
	 miveb5IbdtmjXiRQgPMreUKr+xj6eb/gUzQbBARwLzRfDZvtdL3m99fGVpU7luPnjgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gg1OW2m4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFDC606A32C
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 05:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gg1OW2m4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 738F61F00899
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 05:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796275865;
	bh=fUffjNBxNaC45LDvibpw2PcglB4HlMXhcVq6p7hMy5o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Gg1OW2m4bMV4uwwj8JIX522K7XBBuvGL8UtrCCdttCsiN2gFgAW3o5JyWHAB61+On
	 1CN75+z5f1IcrwPJa5n+rfK5bLUl1dufLHU4aMFIySoyqV6obXMapF5Hhp9ULjtPFo
	 miPdvfMq7ltSh280IhAxcj0A89oP5IDO2Fn0wZ03xBchUUTgWph7GlzircvmgzDjTK
	 edFiSS8fQGpSjwm29qOaWumPkPqANaydLF3BsSAe+LpRaOdAGVKIno5WuTkcmqvLUC
	 7zLvI7vG+mItjWf2hhRebhcrZN++aBAmdFETg0OlPW3kLG4e59jtHv23SgJJZYrdcr
	 Z9EZOFqVy0Xmw==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a194350so223257566b.3
        for <ntfs@lists.linux.dev>; Wed, 02 Dec 2026 21:31:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHeNcRXT9nxMHvpwwURVr22szV+q5CTfu1xDRB86NzhMEOC+5Ju6ILFAtYCI/JUxN1AOz1B@lists.linux.dev
X-Gm-Message-State: APuU4Z/PWrJVfHCcd4N8LuCvF0IH8gRwW+xfKWL9vaixrBda8fLwRv3D
	BaptjSW3zFLdwRmK4hNH9ZA6OERmmu/X1Mzm+erdj1nAiF4WmKmM2cGdye3MP9Q6s4RZs/0/xp/
	l1xTOI+ArRq+Ee4TnR+aCdsOFsQYONkU=
X-Received: by 2002:a17:907:2da6:b0:c51:3c8f:55e8 with SMTP id
 a640c23a62f3a-c5188abe2d8mr2689411966b.46.1796275864025; Wed, 02 Dec 2026
 21:31:04 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203040352.1161120-1-liubaolin12138@163.com> <91816f40-acd5-463f-9b01-de0ea4db871e@163.com>
In-Reply-To: <91816f40-acd5-463f-9b01-de0ea4db871e@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 14:30:50 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-TUeCdOg8D1RxOwi830M-Sui8eBJGihWDcHgzyrLrJXA@mail.gmail.com>
X-Gm-Features: Aa3M54rcfp6olDBhXeew2XIhjBfZF4GVk09459DR0dcowHkkloh9pFrrXyP_xsc
Message-ID: <CAKYAXd-TUeCdOg8D1RxOwi830M-Sui8eBJGihWDcHgzyrLrJXA@mail.gmail.com>
Subject: Re: [PATCH v1 00/13] ntfs: add large folio support for ordinary files
To: liubaolin <liubaolin12138@163.com>
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:23=E2=80=AFPM liubaolin <liubaolin12138@163.com> w=
rote:
>
>
>
> =E5=9C=A8 2026/12/3 12:03, Baolin Liu =E5=86=99=E9=81=93:
> > From: Baolin Liu <liubaolin@kylinos.cn>
> >
> > This series enables large page-cache folios for ordinary, unnamed NTFS
> > regular-file data streams through iomap. It applies to ntfs-next at
> > f674e4b6c315 ("ntfs: serialize export parent reconstruction"), fetched =
on
> > 26 November 2026, with no additional prerequisite patches.
> >
> > Large folios require CONFIG_TRANSPARENT_HUGEPAGE; order-0 fallback rema=
ins
> > available. The policy excludes metadata, SYSTEM-marked files, directori=
es,
> > named/internal streams, MST-protected data, encrypted files and files
> > already using native or WOF compression when initialized. It covers new
> > files, O_TMPFILE files and resident files that grow nonresident.
> >
> > Empty files can change native compression while retaining their origina=
l
> > folio policy. Prepare compressed reads and writes for this case, includ=
ing
> > folios spanning compression units. Retained VMAs can still read; writes
> > through retained shared writable VMAs fault with SIGBUS. New mmap reque=
sts
> > for compressed files remain unsupported.
> >
> > Patches 1-8 fix writeback, cache-coherency, locking and space-accountin=
g
> > issues found during validation without large folios. Patch 8 keeps 2% o=
f
> > the volume, capped at 4096 clusters, for MFT, MFT bitmap and attribute-=
list
> > growth. This reduces f_bavail and data capacity, including for root, an=
d
> > is separate from MFT zone placement. Patches 9-12 handle compression
> > switching, folio I/O and EOF within a base page. Patch 13 enables large
> > folios and documents the scope.
> >
> > Performance measurements compare an order-0 kernel based on 8a27d1f43f1=
b
> > with a large-folio-enabled build of the same base. The setup was x86-64
> > KVM (2 vCPUs, 3 GiB RAM), NVMe-backed raw images on host ext4, 512-byte
> > NTFS clusters and 1 GiB files. fio 3.41 used one buffered psync worker,
> > 1 MiB sequential I/O and 4 KiB random reads. Tracing was disabled durin=
g
> > timing.
> >
> > The mixed workload used four VM boots in control/folio/folio/control
> > order, with five rounds per boot. Values are medians within each boot,
> > then medians across boots:
> >
> >    Metric                            Order-0   Large folios    Change
> >    Warm sequential read (MiB/s)         16012          18616    +16.3%
> >    Warm random read (MiB/s)              5098           6265    +22.9%
> >    Write + fsync (MiB/s)                 2449           2691     +9.9%
> >    mmap page-touch, 50 passes (s)       1.689          1.460    -13.6%
> >    Cold sequential read (MiB/s)          3489           3382     -3.1%
> >    Cold-read task CPU (s/GiB)         0.1295         0.0655    -49.4%
> >    Write task CPU (s/GiB)             0.1550         0.0655    -57.7%
> >
> > CPU figures are fio task user+system time per GiB, excluding host QEMU
> > CPU. A follow-up cold-read-only comparison reused the same read-only
> > image across eight boots (ABBA + BAAB, five rounds per boot). Throughpu=
t
> > was 3568 versus 3619 MiB/s (+1.4%, broadly unchanged), while task CPU
> > fell from 0.1260 to 0.0655 s/GiB (-48.0%). All boots, including one slo=
w
> > control boot, are included. These measurements show lower task CPU cost
> > and gains in cached reads and writes under this VM-backed storage setup=
;
> > they do not establish a general cold-read throughput improvement.
> >
> > Offline consistency checks used ntfsck from ntfsprogs-plus. The x86
> > guests invoked it as fsck.ntfs -n after unmounting the test volumes.
> >
> > Functional and regression tests used the same source trees as this
> > series and its control:
> >
> >    - W=3D1 fs/ntfs builds at every patch boundary with debug and minima=
l
> >      configurations; full x86-64 and ARM64 64 KiB-page kernel builds.
> >    - x86-64 KVM: 111 data comparisons and ten offline consistency check=
s
> >      passed.
> >    - ARM64 TCG with 64 KiB base pages: 136 checks, ten compressed EOF
> >      cases and three offline consistency checks passed; observed folio
> >      orders 1-6.
> >    - Six complete x86-64 KVM xfstests auto runs with identical kernel
> >      configurations and xfstests v2025.11.04-10-gdf376ed02:
> >
> >      Cluster   Control pass/fail/notrun   Series pass/fail/notrun
> >      512 B     306 / 45 / 212             308 / 43 / 212
> >      4 KiB     309 / 45 / 209             309 / 45 / 209
> >      64 KiB    307 / 45 / 211             307 / 45 / 211
> >
> > The control includes patches 1-8, so the auto comparison isolates patch=
es
> > 9-13. All 563 selected tests completed per run, retaining the appliance=
's
> > 210 default exclusions and adding none. There were no new failures or
> > notruns, and notrun reasons matched.
> >
> > Existing failures include consistency errors reported by ntfsck on the
> > scratch filesystem. ARM64 testing did not cover 512 MiB PMD collapse an=
d
> > still reported the existing MFT extent-record diagnostic on 512-byte
> > clusters. Some x86 guests reported root ext4/vda I/O errors after
> > power-down.
> >
> > Baolin Liu (13):
> >    ntfs: limit writeback allocation to the dirty range
> >    ntfs: read compression units without the block device page cache
> >    ntfs: snapshot resident data for direct reads
> >    ntfs: allow vmalloc for large runlist backups
> >    ntfs: preserve delalloc reservations when allocating holes
> >    ntfs: serialize delalloc reservations with cluster allocation
> >    ntfs: respect space reservations when writing compressed data
> >    ntfs: keep space for MFT growth during delayed allocation
> >    ntfs: serialize compression changes with file access
> >    ntfs: complete compressed reads at folio granularity
> >    ntfs: stop compressed reads at EOF within a base page
> >    ntfs: preserve large folios during compressed writes
> >    ntfs: enable large folios for ordinary files
> >
> >   Documentation/filesystems/ntfs.rst |  34 ++++
> >   fs/ntfs/attrib.c                   |  15 +-
> >   fs/ntfs/attrlist.c                 |   2 +-
> >   fs/ntfs/compress.c                 | 317 +++++++++++++++-------------=
-
> >   fs/ntfs/ea.c                       |   7 +
> >   fs/ntfs/file.c                     |  26 ++-
> >   fs/ntfs/inode.c                    |  10 +
> >   fs/ntfs/iomap.c                    |  43 +++-
> >   fs/ntfs/lcnalloc.c                 |  18 +-
> >   fs/ntfs/lcnalloc.h                 |  13 +-
> >   fs/ntfs/mft.c                      |   7 +-
> >   fs/ntfs/ntfs_codec.h               |   2 +-
> >   fs/ntfs/super.c                    |  18 +-
> >   fs/ntfs/volume.h                   |   2 +
> >   14 files changed, 317 insertions(+), 197 deletions(-)
> >
> >
> > base-commit: f674e4b6c315ebe742d08af80659386992d58ce9
>
> Hi Namjae and Hyunchul,
>     I've posted a 13-patch series adding large folio support for ordinary
> NTFS files. It covers buffered I/O and mmap for unnamed, uncompressed
> data streams, while keeping order-0 fallback:
> https://lore.kernel.org/all/20261203040352.1161120-1-liubaolin12138@163.c=
om/
Okay, could you please check Sashiko's review comments ?

https://sashiko.dev/#/patchset/20261203040352.1161120-1-liubaolin12138%4016=
3.com

>
>     In my x86-64 KVM tests with NVMe-backed storage and 512-byte
> clusters, warm sequential reads improved by 16.3% and warm random reads
> by 22.9%. Buffered writes including fsync improved by 9.9%. fio task CPU
> time per GiB also fell by about 48% for cold reads and 57.7% for writes.
>     I also ran kvm-xfstests auto with 512-byte, 4 KiB and 64 KiB
> clusters. With the same baseline fixes in both kernels, we saw no new
> failures or skips after adding large folio support. The cover letter has
> the detailed results.
Thanks for the work and test:)
>
>     I also plan to work with some colleagues and friends to investigate
> the existing failures and the reasons for the skipped tests.
Sounds good.
>     When you have a chance, I'd appreciate your review and any suggestion=
s.
Okay, I will check it.

Thanks!
>
> Thanks,
> Baolin.
>
