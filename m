Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577893;
	b=kMDeM7HlbWa2wN4DlDWgmxpb7geflYre2fnXqWLkKK2DxKOnHD46EVXJ86H/e7SskL00
	 vH1ceaLtDILeRH3/OfCYkKaJefsf1Vlb5381HkCkrwGA/M27keokWtW3gQV+BG7n5mdI5
	 MbN8YHetgsV0A7nPJWkyjsHfHXRvh2P/CVFB0bg17SldaI3isyRDUDF9Aku/5Y7nf9wOk
	 J0bG+C/NOGkNu/ZO2f9zPNjWg5W9pLPZjwqzEvWeIfpukHk4e/lK6w/MGRCXx+p/JbLRs
	 zHGduj9Jf2e2uY+uEt3o/PKAWdCZDrm/w1+HtZz0rcdiblcBSteEU84gHqGs47qJ0sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qsS8AaYxj0kWy2CPi4t4wWLEOaCrrTXv7RyxwJzKh5U=;
	b=WSGsNbhySeapeieuxOjyfrQEc+M4T+4rXNByps6I3n8bWb5uddL30D6b79C2/AV84ul3
	 ZgdJzeYy6AzPHCQ1/mdzGHr3ydCQqeBZAQggUlHjJnXr4WwgnmC1C7/SSZp8FCffh+lCI
	 8l3WUfDXR7WnwaTg1P9xZRPXDVEn1GRugRoKMdZazmUJ/iSk72LpAD18/hjNRmMMaFjxU
	 +6j1EIOp/Xgfgzn12yPx6ZOcgtpFDASsK5qadSJnDvRrIvPipbS6CiSYgc2vGz9GpT0xH
	 iEwQYI0XP+qkue7cmoStdChb+mI685HWbodSQ+/vBXnVNqt8ioF5qhofFGv8xLC+w0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Viq+pW6A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D17606A32D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 07:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Viq+pW6A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CF141F000DA;
	Fri, 18 Dec 2026 07:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577892;
	bh=qsS8AaYxj0kWy2CPi4t4wWLEOaCrrTXv7RyxwJzKh5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Viq+pW6AaRMKHDnKknp8m01X3lcEkosW5EbBTG4r3dKUb+h2uR3IpLBBAbGtxTZGL
	 L/ucMzGja9nKPNGrDGtHqoWzn3UbAw1+Y5K+by68sIOoC4rZp/wVvZK03c1sphRUN4
	 aOWuixVqGX7WsBbWQWNkUv0HM6jiJaLapfu6qNRKpCg3LUTJmkMrHTei51Wnxf05hX
	 B7SHq+VbqHgbPKFKbR3dGVubAak1pZ4/Qqc4u1ETnJJXYtwLqF3vkOLfMDQ2vC1+Pq
	 Gmmz8noW1SuTrVTowmmRPAIU7KvlzPL5/QYDu2WXKAakCE2kQuttJvP92HOt9U4CZy
	 JEOPznefLcGdw==
Message-ID: <sashiko-outbox-276881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/6] ntfs: read initialized_size under size_lock in
 the iomap paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218065655.2253323-3-zenghongling@kylinos.cn>
References: <20261218065655.2253323-1-zenghongling@kylinos.cn>
 <20261218065655.2253323-3-zenghongling@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:11:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: hot-path size_lock rwlock and cacheline bouncing in
  iomap I/O
- [Low] ntfs: redundant size_lock acquisitions in write iomap begin
  paths
--

commit f01f81a980349d31750ca2a617e7fa6697341496
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: read initialized_size under size_lock in the iomap paths

This commit wraps reads of ni->initialized_size in read_lock_irqsave() /
read_unlock_irqrestore() on ni->size_lock across the ntfs iomap read, write,
and bio completion paths so each decision uses a consistent snapshot.

Link: https://lore.kernel.org/r/awfxvg7w_i49JxBv@hyunchul-PC02

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 616a40a7925ab..ad562f916933d 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -17,11 +17,14 @@ static void ntfs_iomap_put_folio_non_resident(struct =
inode *inode, loff_t pos,
>  {
>  	struct ntfs_inode *ni =3D NTFS_I(inode);
>  	unsigned long sector_size =3D 1UL << inode->i_blkbits;
> +	unsigned long flags;
>  	loff_t start_down, end_up, init;
> =20
>  	start_down =3D round_down(pos, sector_size);
>  	end_up =3D (pos + len - 1) | (sector_size - 1);
> +	read_lock_irqsave(&ni->size_lock, flags);
>  	init =3D ni->initialized_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> =20
>  	if (init >=3D start_down && init <=3D end_up) {
>  		if (init < pos) {

[Severity: Medium]
Does taking ni->size_lock with read_lock_irqsave() on every iomap I/O path
introduce unnecessary atomic RMW and cacheline-bouncing overhead?

Because fs/ntfs does not enable large folios,
ntfs_iomap_put_folio_non_resident() runs on every 4 KiB folio during
buffered writes, and ntfs_iomap_read_end_io() runs asynchronously on block
completion CPUs for every read bio (with ntfs_read_iomap_begin_non_resident=
()
also taking size_lock on every mapped read extent).

Under qrwlock, read_lock_irqsave() and read_unlock_irqrestore() disable and
restore local IRQs and execute two atomic RMWs on ni->size_lock.  Because
size_lock sits at offset 0 of struct ntfs_inode in the same cacheline as
read-mostly fields such as state, flags, mft_no, count, and vol, those RMWs
dirty and bounce cacheline 0 across CPUs.

Since these call sites only snapshot the single 64-bit ni->initialized_size
scalar and immediately drop the lock, an i_size_read()-style lockless reader
(smp_load_acquire()/READ_ONCE() on 64-bit and seqcount_t on 32-bit SMP)
would avoid IRQ masking, atomic RMWs, and cacheline-0 false sharing.

[ ... ]

> @@ -516,9 +528,14 @@ static int ntfs_write_simple_iomap_begin_non_residen=
t(struct inode *inode, loff_
>  		iomap->flags =3D IOMAP_F_NEW;
>  		if (lcn <=3D LCN_HOLE) {
>  			loff_t end =3D offset + length;
> +			loff_t initialized_size;
> +
> +			read_lock_irqsave(&ni->size_lock, flags);
> +			initialized_size =3D ni->initialized_size;
> +			read_unlock_irqrestore(&ni->size_lock, flags);
> =20
>  			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
> -					end < ni->initialized_size)) {
> +					end < initialized_size)) {
>  				loff_t z_start, z_end;
> =20
>  				z_start =3D vcn << vol->cluster_size_bits;
> @@ -531,18 +548,24 @@ static int ntfs_write_simple_iomap_begin_non_reside=
nt(struct inode *inode, loff_
>  			}
>  			if ((!err || err =3D=3D -EPERM) &&
>  			    max_clu_count > 1 &&
> -			    (iomap->length & vol->cluster_size_mask &&
> -			     end < ni->initialized_size)) {
> +			    (iomap->length & vol->cluster_size_mask)) {
>  				loff_t z_start, z_end;
> =20
> -				z_start =3D (vcn + max_clu_count - 1) <<
> -					vol->cluster_size_bits;
> -				z_end =3D min_t(loff_t, z_start + vol->cluster_size,
> -					      i_size_read(inode));
> -				if (z_end > z_start)
> -					err =3D ntfs_zero_range(inode,
> -							      z_start,
> -							      z_end - z_start);
> +				/* Re-read: the zeroing above blocks on I/O. */
> +				read_lock_irqsave(&ni->size_lock, flags);
> +				initialized_size =3D ni->initialized_size;
> +				read_unlock_irqrestore(&ni->size_lock, flags);
> +				if (end < initialized_size) {
> +					z_start =3D (vcn + max_clu_count - 1) <<
> +						vol->cluster_size_bits;
> +					z_end =3D min_t(loff_t,
> +						      z_start + vol->cluster_size,
> +						      i_size_read(inode));
> +					if (z_end > z_start)
> +						err =3D ntfs_zero_range(inode,
> +								      z_start,
> +								      z_end - z_start);
> +				}
>  			}
> =20
>  			if (err =3D=3D -EPERM)

[Severity: Low]
Can the first read_lock_irqsave(&ni->size_lock, ...) be skipped when
initialized_size is not needed?

Whenever vcn_ofs is non-zero or iomap->length >=3D vol->cluster_size, the
head-zeroing condition never checks end < initialized_size, so the first
lock acquisition is unused on common cluster-aligned writes.  On aligned
multi-cluster writes with an unaligned tail, head zeroing does not run yet
ni->size_lock is acquired twice back-to-back.

ntfs_write_da_iomap_begin_non_resident() has the same pattern; guarding the
first read behind !vcn_ofs && vol->cluster_size > iomap->length avoids both
the unused acquisition and the redundant re-read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065655.2253=
323-1-zenghongling@kylinos.cn?part=3D2
