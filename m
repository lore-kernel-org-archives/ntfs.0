Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887281;
	b=vgT7fv2CvcjA3M48nI7Ke8fVqn/gyf6EgLMlBDVXcoFjnkjEEpaiYB5i8F5hlXjAG17R
	 ETF0Zbw4+92O6v6aZx3nFPFNQmK5/L84a+OBJxdLW4DgRbKP7zDr/J06n144oh5p527Mt
	 b6lB+A5nilmZ3xxrb7vNL86ZocJNfnHf3TceV4WCzRTYk95JHJLroWt88BcNHVPD0VUks
	 k+2+pymUf0HuVtZe3WzyXVdJMvgJvrHm9xq7ho+qCGNu3AM/PtqHoq3538eNqNNmh4HFV
	 dFF2Z0ALh9586ai5SJsrmAisLQ0ske9iOza0+3dyJ4QBwa8nI6XKqLDCXq5fLEjE4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZNcklBjMr+TP3/U0lxG+GhkfdFH2peShNfpitLieAOQ=;
	b=quSFbOC5f8jkHdcdzjUZBYPyR+iUdTG9rrFP2IvhX90c048JpsYI5c9MQa5wvzFHqS0K
	 R9mw1Z/Tsd1mvU4kjyGTfQfw1mNm785Ccoln9G0WEFrAR6zq621czPNiVt3/YkPIb6eho
	 /khDwNDP6MP1gmHv5jxJ2yM6gDs7jTSvGJsMVV1MjEMisk/NzFsqqAnHBjSOQ7IrEmEGr
	 Eit+k/CYrRGxy0St1xGj2f0wjeNs1gBKID/U8r2HccmfLoiny/j6JU++15xB96kFMB3de
	 Z9TE7bbIOHE2+kVfMG7iHin4oVQ0MEf/nXXbDLczGf+JIFe0UJ0oM7mbqLnQihTkluA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLwkB6Lt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9B7606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 21:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLwkB6Lt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234341F000D9;
	Mon, 21 Dec 2026 21:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797887281;
	bh=ZNcklBjMr+TP3/U0lxG+GhkfdFH2peShNfpitLieAOQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OLwkB6LtLe2DmhZdI9HT+BTujimPDsmJcO8Im8N+zNAC/kVtzrlC5IaXf2KNMHink
	 zm1ku4RjDLtIVebcjcjUmczlRXejxEQ3ZC+ApkUbwJ2IUokPkfGHQHcLcaur6JuRjn
	 1xd98Jhxi7wLNkFj0PnlBsLuyXblqLD2FLEF0dVDkobWI6tHFevHjqu3zrIw2uBYdw
	 dwhXAxN7/TCJslSf9NlWyDvswIJhtEYEffFtiUy+gxrwZPxJsIW2l/jFzaYfhE9MsW
	 P2BBqFQ1RNu/Zy6ocBUi3TtD4Od4M/+VKR+Jy5gTYD6ifeoaDylP7C5IT8z2DT8ZFi
	 z4XnNXhA1XbAQ==
Message-ID: <sashiko-outbox-283319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/5] ntfs: do not hold mrec_lock while readdir copies
 names to user space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v5-5-208eacbbb9fa@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
 <20261221-ntfs-metadata-folio-nofs-v5-5-208eacbbb9fa@proton.me>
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
Date: Mon, 21 Dec 2026 21:08:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_readdir() allocates 32 KiB upfront via kvmalloc()
  bypassing slab
- [Low] ntfs: oversized entries and missing slack multiply
  ntfs_readdir_fill() lookups
--

commit 7e483e7f53bf90b48b9e28f27757053d4e2ae319
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not hold mrec_lock while readdir copies names to user space

This commit buffers directory entries in ntfs_readdir() under mrec_lock
and emits them to user space after dropping the lock, avoiding a deadlock
when dir_emit() faults on a memory-mapped file in the same directory.

Link: https://github.com/xerrni/linux-ntfs

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 76a3d40bb8f50..0f322900daf13 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c

[ ... ]

> +struct ntfs_readdir_name {
> +	loff_t pos;
> +	unsigned long ino;
> +	u16 size;
> +	u16 key_length;
> +	u16 name_len;
> +	u8 dt_type;
> +	struct file_name_attr key;
> +};
> +
> +/* The size of the largest struct ntfs_readdir_name. */
> +#define NTFS_READDIR_NAME_MAX						\
> +	ALIGN(sizeof(struct ntfs_readdir_name) +			\
> +	      NTFS_MAX_NAME_LEN * sizeof(__le16) +			\
> +	      NTFS_MAX_NAME_LEN * NLS_MAX_CHARSET_SIZE + 1,		\
> +	      __alignof__(struct ntfs_readdir_name))

[Severity: Low]
Does struct ntfs_readdir_name need to embed the full 66-byte
struct file_name_attr key?

ntfs_collate(COLLATION_FILE_NAME) -> ntfs_file_compare_values() only reads
file_name_type, file_name_length, and file_name[].  The 64 unused metadata
bytes roughly double the number of ntfs_readdir_fill() chunks, repeating
mrec_lock and full B+tree ntfs_index_lookup() traversals.

In addition, ntfs_readdir() sizes bounded buffers as 4 * actor->count
without adding NTFS_READDIR_NAME_MAX tail slack.  For a 4 KiB user buffer,
only 14240 bytes of the 16 KiB buffer are usable, forcing a second
ntfs_readdir_fill() round-trip on almost every 4 KiB getdents64() call.

[ ... ]

> +static int ntfs_readdir(struct file *file, struct dir_context *actor)
> +{
> +	struct ntfs_inode *ndir =3D NTFS_I(file_inode(file));
> +	struct ntfs_file_private *private;
> +	const bool bounded =3D actor->count > 0;
> +	u32 size =3D NTFS_READDIR_MAX_BUF, fill =3D NTFS_READDIR_MIN_BUF;
> +	int err =3D 0, used, i;
> +	bool first =3D true;
> +	u8 *buf;

[ ... ]

> +	/* A copied name is about four times as large as its struct dirent. */
> +	if (bounded) {
> +		size =3D clamp(4ULL * actor->count, NTFS_READDIR_MIN_BUF,
> +			     NTFS_READDIR_MAX_BUF);
> +		fill =3D size;
> +	}
> +	buf =3D kvmalloc(size, GFP_KERNEL);
> +	if (!buf)
> +		return -ENOMEM;

[Severity: Medium]
Can ntfs_readdir() avoid allocating 32 KiB upfront via kvmalloc() on every
directory read?

On 4 KiB-page kernels, KMALLOC_MAX_CACHE_SIZE is 8 KiB
(NTFS_READDIR_MIN_BUF), so a 32 KiB request bypasses per-CPU slab caches
and asks the buddy allocator for an order-3 block without
__GFP_DIRECT_RECLAIM (stripped by kmalloc_gfp_adjust() above PAGE_SIZE).

Under modest fragmentation, this falls back to vmalloc() and vfree() on
every getdents64() or iterate_dir() call, causing vmap lock contention,
page-table churn, and cross-CPU TLB shootdowns.  Unbounded callers like
ksmbd_vfs_empty_dir() stop after one entry yet still pay this cost.

Allocating NTFS_READDIR_MIN_BUF (8 KiB, from kmalloc-8k) initially and
growing the buffer only when a second chunk is needed would avoid this
regression for small directories and early-stopping callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ntfs-metad=
ata-folio-nofs-v5-0-208eacbbb9fa@proton.me?part=3D5
