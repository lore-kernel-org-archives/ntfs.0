Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127831;
	b=YQclZqXO/x7pJ2a9Jjx5dg4uHYvqA7vfpatnQYVoTtLyz6rx2eqQPaAox+2ffG63DjlW
	 maZVYKZUhfwpjz8/rWRoZo4g/vgDTCquss1h1boyaX3oH6I4sUbmhaH6ipB15VDjHnrpd
	 mMid/PhQpDUeVB7enKCfFh5+8EZPy5slUeOVmwAyNOXuf2fK/d/QAlBsGbziq5Pe6Bwlr
	 50aI3jdY/h9gJ5rkpNTvH4Rg6sAQsKVVezV13F5e8heRtFskoA252F0sN3N4KO//++oyq
	 zsAsM5G8PM3hdYxhr3hHapD9U6uvTlzqxjjug+sfmfYVN8LJFmgM917sWw/fQ7AlTjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tYkADD8oHy1e9zsxjTwM3NkADCiyaGkFyCyjuyy1opY=;
	b=lYVePWIL2ig5NouFBNc7C8g/059EpUYpL3TS+bQkDLRYiBP7ZirgXp58Z+Z6uUbFzfmQ
	 aqFfYSks2zolCdI1/YfAEZlhwC7W6CLoiwjvW5a3/MjGiq+0bbiwhFyqtepSRAjrxMXMw
	 dc4ZuyD8JoAb7jkulPqqzVy4iGlXcszHKcZ+DCZ6Yl7dQbvg7kTuLaICpOlzfWK84orcN
	 DadQz+gDcjk/OkidWHa9/pUElPG6/R9JecSBR7zklrB+DNk8QwFoMKPJHyiFXKBo8XZKv
	 QkJV+yj2hf+B8YHeWq3cOH+EVSSH2zHOdCizihr51IxnyqUNMXHVgCWMyd9VbItLvaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdOiYT1D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAEC606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 15:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdOiYT1D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409F01F000DA;
	Thu, 24 Dec 2026 15:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798127831;
	bh=tYkADD8oHy1e9zsxjTwM3NkADCiyaGkFyCyjuyy1opY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cdOiYT1DxcR0FPLiy1+CE4/XDE2K8pfUBIykb8R3OmrR1wR6jZTcecJ0sVzLiVAAo
	 zQuuNQe703bY41VgwKlvV5Npz437m2Mp/sb9qMPAOnPCJcMaqeN4S0gSlXSvQdO1KB
	 wCCkuK0zn19b8sIaQp/ahW9A1WQ3eBkO5W7SSkCVz9tnRnDwiwrrkN22uyJqyttWdj
	 PNu1HzLYaeeAcsh9ai/L//VT7b6vJdrcfTH1kF5hdPCxu+arytZxxg/5bzqc2vhUgA
	 yCS9eKnoNg+HHKzlO2zR+EHsSSgvxMYpV+Txf22UUiAm/VW47PeH3xFmjeL5sMXcC6
	 noEOa+SCvMKVA==
Message-ID: <sashiko-outbox-287482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: enable cgroup-aware writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224151809.665945-1-baolin.liu@linux.dev>
References: <20261224151809.665945-1-baolin.liu@linux.dev>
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
Date: Thu, 24 Dec 2026 15:57:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ntfs: global metadata inodes lack REQ_META causing lcnbmp_lock
  stall on fsync
- [Medium] ntfs: MFT writeback pins non-root cgwb and lacks cgroup owner
  accounting
- [Medium] ntfs: ntfs_start_mft_writeback() pins offline cgwb and cgroup
  until unmount
--

commit 9ba9a5108c4f4f38cf525b7eca5fde3d3b7a7430
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: enable cgroup-aware writeback

This commit enables cgroup-aware writeback on NTFS mounts by setting
SB_I_CGROUPWB in ntfs_fill_super().

> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index a939484a01aed..b2129f2e219cc 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c
> @@ -2805,6 +2805,7 @@ static int ntfs_fill_super(struct super_block *sb, =
struct fs_context *fc)
>  	sb->s_maxbytes =3D MAX_LFS_FILESIZE;
>  	/* Ntfs measures time in 100ns intervals. */
>  	sb->s_time_gran =3D 100;
> +	sb->s_iflags |=3D SB_I_CGROUPWB;
> =20
>  	sb->s_xattr =3D ntfs_xattr_handlers;
>  	/*

[Severity: High]
Can enabling SB_I_CGROUPWB stall the entire volume behind a throttled
cgroup on fsync()?

Volume-global metadata inodes like vol->lcnbmp_ino ($Bitmap) do not set
AS_KERNEL_FILE and use ntfs_aops -> iomap_writepages().  Once a throttled
cgroup faults in and dirties $Bitmap folios, vol->lcnbmp_ino attaches to
that cgroup's bdi_writeback.

When an unthrottled task or root calls fsync(), ntfs_file_fsync() holds
down_write(&vol->lcnbmp_lock) across write_inode_now(vol->lcnbmp_ino, 1).
iomap_alloc_ioend() binds the bio to the throttled cgroup via
wbc_init_bio() without REQ_META.

Because bio_issue_as_root_blkg() requires REQ_META, __blk_throtl_bio()
throttles the writeback while vol->lcnbmp_lock is held, stalling all
cluster allocations, frees, and concurrent fsyncs across the mount.

Keeping metadata inodes on the root writeback context (for example via
AS_KERNEL_FILE) or setting REQ_META on metadata writeback bios would
avoid this priority inversion.

[Severity: Medium]
Does vol->mft_ino ($MFT) get permanently pinned to the first non-root
cgroup that dirties an MFT record?

With SB_I_CGROUPWB set, vol->mft_ino has neither AS_KERNEL_FILE nor a
root i_wb at mount.  The first non-root cgroup that calls
ntfs_mft_mark_dirty() -> iomap_dirty_folio() -> inode_attach_wb() binds
vol->mft_ino->i_wb to that cgroup's bdi_writeback.

Because ntfs_mft_writepages() and ntfs_write_mft_block() never call
wbc_account_cgroup_owner() or wbc_init_bio(), wbc_detach_inode() sees
zero accounted bytes and never triggers inode_switch_wbs().

Volume-wide $MFT dirty stats and background writeback then stay pinned to
that cgroup while it stays online, head-of-line blocking $MFT flushes
behind its flusher and skewing its wb->avg_write_bandwidth.

This also contradicts the commit message claim that $MFT writeback
remains attributed to the root cgroup: synchronous $MFT bios from
ntfs_file_fsync() inherit current's blkcg, and other metadata inodes
($Bitmap, $MFT/$BITMAP, $LogFile, $MFTMirr) use iomap_writepages().

[Severity: Medium]
Could ntfs_start_mft_writeback() pin an offline cgroup's bdi_writeback,
mem_cgroup, and blkcg until unmount?

When a task in a non-root cgroup modifies a file and calls fsync(),
write_mft_record_nolock() -> ntfs_start_mft_writeback() calls
inode_attach_wb(ctx->mapping->host, NULL) on vol->mft_ino without
dirtying it or placing it on wb->b_attached or wb->b_dirty_time.

Because write_mft_record_nolock() waits for writeback to complete before
ntfs_file_fsync() calls write_inode_now(vol->mft_ino, 1),
writeback_single_inode() returns early without calling
inode_cgwb_move_to_attached(), leaving vol->mft_ino->i_io_list empty.

When that cgroup is removed, cleanup_offline_cgwb() only scans
wb->b_attached and wb->b_dirty_time and never detaches vol->mft_ino,
pinning the offline cgwb, mem_cgroup, and blkcg until ntfs_put_super().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224151809.6659=
45-1-baolin.liu@linux.dev?part=3D1
