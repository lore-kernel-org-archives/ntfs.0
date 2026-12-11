Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027771;
	b=HU9F0YifrYUywTYEdgSF0tIJs+fJne0kKGaQCGe9g8D+T9/HUliC8Xj7WqQyvJ/YjM+S
	 Mgz3jGMaEvWyCVoi//U5MQltaSTuSkHKq4p430yccrxOGSQpPY3KxSfr6udufjCxwYYoh
	 i1kwGV4U2bt/W8NzFDTyl5BdYywOD43aK8E6cuwLYHcTx+FdEdndVuy0dASlUJR+/hx13
	 nWrmAhmSMdWoSERVS+BY3WRTGCItxBj2AltG2iFqJVIsHcvF1roZpO0JjGNarSco3TSgG
	 MvbALFe/StU4krrdTgxEWqUkskBri+0p4TBMzygQygFj9pS7A4xQyKMeeVyCnOM2EyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OSLS6t50dcQPkbgdS7fNYKdrwCmvxBTJUdWuFDHO/FU=;
	b=g2E64EGNjIQOl2VwB04Lm9uXO1d6L6zYuSkCkQ4SmJXkDqeeFWuWNYfqbsHkZRKkCs4z
	 rih/43OHdqSPKFSNX7ACm367aB/9DYMfrWj1FZJQCdhh2cWfeDrT2ZqS7naOZmRnvHEMC
	 YVxVNgS21VpFZa2Pb/L5KAyvVnEoGI7Uumh6a3JBdWnGOsdTPFkRn9WkVZkFpOgis0YFf
	 Thcub/fIRRt1oDFemThfSE8WIDbkPNYvQuqRbBH7HL9vhcNcDA4Gc28j6m6ll4P5AW+F9
	 0l5ZWr2XhDZbw7M1G9rn/yaF6aqMcJZWC0OH3Wf4UzASBXkudA1rLDMy6APWXR5dreg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQBaJHEs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2321B606A31D
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQBaJHEs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAC2E1F01563;
	Fri, 11 Dec 2026 22:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027770;
	bh=OSLS6t50dcQPkbgdS7fNYKdrwCmvxBTJUdWuFDHO/FU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UQBaJHEs+Ca3uDtILbSccolKYRbU8CKYWi6r93NmyiKwP6y+Ez9bYB5OtiZiiGUAc
	 TivgxTcdIgkaJnI3IzbuBLpD4pMRs8UF6laPn4QeFwmhpHlzAsiU3Kfia/nQG7ukFN
	 WMjFOymmszCjAhRiP+dJX1TDFKeykaLKChVavN3GWTie8q+iA8VcsFl8A6DliwcAhI
	 az72ymjASgpNlxGTS4T3occegAlW8gekTfugrp8I2q9dhN8uLsAf2XnRdBJ+5Z6CfC
	 vCnEOfSpMnX168GsJf54TE3X/gq543cVn1BR1PRUBuAobUFvLnmzpM8g7C5RyPbg7O
	 SMP1Y+kBdrgKg==
Message-ID: <sashiko-outbox-264667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/18] ntfs: zero new delalloc clusters even when
 writeback allocates them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-9-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v9-9-989a44664d2d@proton.me>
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
Date: Fri, 11 Dec 2026 22:22:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional invalidate_lock in
  ntfs_write_iomap_begin_non_resident()
--

commit 50fe90bc8d70ec3ba14dce8415a631c36f559070
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero new delalloc clusters even when writeback allocates them

This commit holds mapping->invalidate_lock across
ntfs_write_simple_iomap_begin_non_resident() and switches ntfs_zero_range()
to the plain seek iomap ops so concurrent writeback does not abort
partial-cluster zeroing.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 8cb1524779ed7..ed4c08faeb60d 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -777,16 +740,27 @@ static int ntfs_write_iomap_begin_non_resident(stru=
ct inode *inode, loff_t offse
>  	struct ntfs_inode *mrec_ni =3D ntfs_inode_is_named_stream(ni) ?
>  			ntfs_base_inode(ni) : ni;
> =20
> -	mutex_lock(&mrec_ni->mrec_lock);
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN) {
> +		int err;
> +
> +		/*
> +		 * A hole becomes delalloc here and the rest of its partial
> +		 * clusters is zeroed after the locks below are dropped: keep
> +		 * page faults, which could write into those clusters, out
> +		 * until then.
> +		 */
> +		filemap_invalidate_lock(inode->i_mapping);
> +		mutex_lock(&mrec_ni->mrec_lock);
> +		err =3D ntfs_write_simple_iomap_begin_non_resident(inode, offset,
> +								 length, iomap);
> +		filemap_invalidate_unlock(inode->i_mapping);
> +		return err;
> +	}

[Severity: Medium]
Does taking inode->i_mapping->invalidate_lock exclusively on every
non-resident buffered write add unnecessary contention to overwrites?

Partial-cluster zeroing via ntfs_zero_range() only runs for unaligned
writes into holes below ni->initialized_size.  Overwrites of mapped
extents, existing delalloc runs, and cluster-aligned writes never zero
anything, yet still take exclusive invalidate_lock.

Because mmap faults (filemap_fault() and ntfs_filemap_page_mkwrite()) hold
invalidate_lock shared across I/O without inode_lock, buffered overwrites
on the same inode now stall behind in-flight faults and block new shared
readers, while faults wait on ntfs_map_runlist() I/O and dirty throttling.

Could ntfs_write_simple_iomap_begin_non_resident() check the runlist under
mrec_lock and runlist.lock first, and only drop them to acquire
filemap_invalidate_lock() and retry when a hole actually needs
partial-cluster zeroing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v9-0-989a44664d2d@proton.me?part=3D9
