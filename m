Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837882;
	b=XsP9GRVSMrfZHP1K4Ru+IEGqgspMb/5UsmJ+HFYIXGdluO1fMhkXQVKVHr6iV+OzF99y
	 4gvO6F91Ce3savwiOasa9U+p+xuohkeZea4BzVClaoiyNCeba/rSvdq0wyfQlahh+8QLx
	 CHCNLZi8U9FKDUm1dIDWQtIR21Ib8qjSALflEiIPFVNfWBsPxkHJ6/1egoktjqPxmxyFI
	 w1NjH0dVKHZ2tNAFYZzhgYV0LiAQb8PF1VlrCfWzX2hyg0sXB3MEnBZ91OWuhqDyMujry
	 iz47837/7VTYYqzdR/iJgonzrJ7z5Ju4V6ObbAUgVNDjoOV+hFTN4elmt6ZD5LmY90A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nJNua35uCjtT/u795mbIcTxG4okbQyeXZUD93R2X6Rw=;
	b=OhHdHP113E8h+iWD3HV2J6Dk2MCPfzxNFg3HpKf6OvZ5GJQKlGJfAQszhBp/7TzCYgaY
	 +Ex57trQswnmCY6Szmgch/uERRjUsVEMDyyUz9Um5kA/d6X8887idAO411c6iBmLQEHqQ
	 prkA5+9AhPdiJ5FWjXW+rv42mah/d88EnPzX4OYV90NNXb0dbISn8U0ZnW3EViR7aKbSg
	 MwndPi9mZDiWrBj8Ab1/IRuZ2euhiLMgliqdD0xQm/c2vq28s827gq3XcXgSF3qehxaYy
	 vl+3d2xyOrR4ajCCMn/ia2H3UsLeti1ibs4J15SkEEfdSW1ZIpMd31s5dOlr3OATAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iGW/Q3u8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FEA606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 07:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGW/Q3u8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E4141F000D9;
	Mon, 21 Dec 2026 07:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797837881;
	bh=nJNua35uCjtT/u795mbIcTxG4okbQyeXZUD93R2X6Rw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iGW/Q3u81Q4Zh1dza6TpB6WRb53sHb4zAqu+XpvLqobOs1Jj8p0AWD8x8JAcu5utO
	 HlNO1+1nQR73SykCk+lQl3yLDJS/EQ4yanDSEwEmLC73DMQll5dN9BdhxIECI4Icss
	 xhGotoeHc60HtndkOZjiHZ/3vESzmZiS1a8V5aOLr4ad5ue+iKlUICiDviheQydat2
	 4tFgJU0x1My0/UXEwynLyRqDRqH74P/mT9zopOKvX8K4QWfOtQVeYnVovGL7x2KYMb
	 8xgY3vtn+arKfzGUGxAzsOhNFwKbGA5NcG5yHIlEGACL/LyFo9B/YuXFtSUlSjN3LC
	 Fp1XKRFd5YScg==
Message-ID: <sashiko-outbox-281093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] ntfs: do not hold mrec_lock while readdir copies
 names to user space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v3-5-4ba8d08cc8ed@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
 <20261221-ntfs-metadata-folio-nofs-v3-5-4ba8d08cc8ed@proton.me>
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
Date: Mon, 21 Dec 2026 07:24:41 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ntfs: ntfs_readdir() returns early after one buffer, breaking
  iterate_dir()
- [Medium] ntfs: single-buffer ntfs_readdir() causes O(P^2) readahead
  and alloc churn
- [Medium] ntfs: ntfs_readdir_fill() copies skipped DOS and hidden
  entries into buffer
- [Low] ntfs: staging buffer cap ignores index_block_size and swallows
  -EIO
- [Low] ntfs: ntfs_readdir() over-fetch amplifies reparse lookups on
  small buffers
--

commit 80d2c0ee358fc9ddb36d7722614fcf70d228ffa6
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not hold mrec_lock while readdir copies names to user space

This commit splits ntfs_readdir() so index entries and their d_type are
copied into a staging buffer of up to 32 KiB under mrec_lock, and then
converted and emitted to the caller after dropping the lock.

Link: https://github.com/xerrni/linux-ntfs

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 76a3d40bb8f50..732cf2b509909 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c

[ ... ]

> @@ -854,8 +866,8 @@ static int ntfs_readdir(struct file *file, struct dir=
_context *actor)
>  			 */
>  			ie_pos =3D private->curr_pos;
> =20
> -			if (actor->pos > vol->mft_record_size && ictx->ia_ni) {
> -				err =3D ntfs_ia_blocks_readahead(ictx->ia_ni, actor->pos);
> +			if (*ppos > vol->mft_record_size && ictx->ia_ni) {
> +				err =3D ntfs_ia_blocks_readahead(ictx->ia_ni, *ppos);
>  				if (err)
>  					goto out;
>  			}

[Severity: Medium]
Does re-running ntfs_ia_blocks_readahead() on every 32 KiB refill turn
large directory scans into O(P^2) page-cache walks?

ntfs_ia_blocks_readahead() asks for readahead of all remaining pages to
EOF, so page_cache_ra_unbounded() walks every remaining page in i_pages.
Returning after one 32 KiB buffer makes INT_MAX callers like ovl_dir_read()
re-enter ntfs_readdir() roughly P/8 times for a P-page directory.

Each extra pass also repeats the B-tree descent in ntfs_index_lookup() and
an order-3 kvmalloc(32 KiB)/kvfree(), which falls back to vmalloc()/vfree()
under memory fragmentation.

[ ... ]

> +		ie =3D (struct index_entry *)(buf + used);
> +		memcpy(ie, next, len);
> +		ie->reserved =3D cpu_to_le16(ntfs_ie_dt_type(vol, next));
> +		used +=3D len;
> +		ie_pos +=3D len;

[Severity: Medium]
Why copy skipped entries into buf only for ntfs_filldir() to drop them?

ntfs_ie_dt_type() already calls ntfs_ie_is_skipped() under mrec_lock, yet
ntfs_readdir_fill() still copies FILE_NAME_DOS, hidden, and system entries
into buf and charges their length against size.  On Windows-formatted NTFS
volumes with 8.3 DOS names, that wastes roughly half of the staging buffer.

Across contiguous runs of skipped hidden or system entries, every 32 KiB
also forces the outer loop to drop mrec_lock, re-enter ntfs_readdir_fill(),
and repeat the B-tree lookup and readahead.  Skipping them before copying
avoids both.

[ ... ]

> +	if (err && private) {
> +		private->curr_pos =3D used ? ie_pos : *ppos;
> +		private->end_in_iterate =3D true;
>  	}
>  	ntfs_index_ctx_put(ictx);
> -	kfree(name);
>  	kfree(nir);
>  	kfree(ra);
>  	memalloc_nofs_restore(nofs_flags);
>  	mutex_unlock(&ndir->mrec_lock);
> +	return private ? used : -ENOMEM;
> +}

[Severity: Low]
Can this return swallow the -EIO set when an index entry exceeds size?

When ntfs_readdir_fill() hits an entry larger than buf with !used, it sets
err =3D -EIO and jumps to out.  Because private is always allocated before
entering the loop, returning private ? used : -ENOMEM discards -EIO, sets
end_in_iterate =3D true, and silently truncates the directory.

This can happen on 16 KiB or 64 KiB PAGE_SIZE kernels because
ntfs_read_locked_inode() allows index_block_size up to PAGE_SIZE and
ntfs_index_entry_inconsistent() permits padded entries up to the block end,
while ntfs_readdir() caps buf at [4 KiB, 32 KiB] regardless of block_size.

[ ... ]

> +	/* An index entry is about three times as large as its struct dirent. */
> +	if (actor->count > 0)
> +		size =3D clamp(3ULL * actor->count, NTFS_READDIR_MIN_BUF,
> +			     NTFS_READDIR_MAX_BUF);
> +	buf =3D kvmalloc(size, GFP_KERNEL);

[Severity: Low]
Does clamping size to [4 KiB, 32 KiB] and scaling by 3x cause heavy
over-fetch and repeated reparse-point lookups on small user buffers?

old_readdir() passes actor->count =3D=3D 1, which clamps to 4 KiB and fetch=
es
around 40 entries per call only to discard all but one on -ENOSPC.  With
long 3-byte UTF-8 names in a 4 KiB buffer, an index entry is smaller than
struct linux_dirent64, so 3x sizing fetches ~4x more entries than fit.

Because ntfs_readdir_fill() runs ntfs_ie_dt_type() for every buffered entry
under mrec_lock, each discarded tail entry repeats ntfs_iget() and
ntfs_attr_readall() in ntfs_reparse_tag_dt_types() on the next call.

[ ... ]

> +		/*
> +		 * Return what fits in one buffer. Filling it again for a user
> +		 * buffer that is nearly full costs more than the next call. But
> +		 * go on if all entries were skipped: that is not the end.
> +		 */
> +	} while (!emitted && !private->end_in_iterate);

[Severity: High]
Does exiting after a single 32 KiB buffer break in-kernel callers that
expect iterate_dir() to scan the whole directory?

Callers such as ksmbd_vfs_lookup_in_dir() and nfsd4_list_rec_dir() call
iterate_dir() once with ctx.count =3D=3D 0 and expect iteration to continue
until dir_emit() returns false or EOF.  Stopping as soon as emitted is true
causes files beyond the first 32 KiB of index entries to be missed.

It also breaks ecryptfs_readdir(), where ecryptfs_filldir() returns true
for skipped plaintext names without emitting to userspace; if a full 32 KiB
buffer contains only skipped names, getdents64() sees premature EOF.
Looping while (!private->end_in_iterate) preserves the iterate_dir() contra=
ct.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ntfs-metad=
ata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me?part=3D5
