Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842110;
	b=0M1C9MPpHH+ByDKau7Wdy+9T8F1bvxoVu1JYnzaXVapjeBdGPs0aymExnZw9c8wNNxBI
	 HSEQPZyZB8xE69DnD1vQvmm+jwyHqY5z3fyFu2yuqF3ad7foAFV8rVFI6kGgN4NuqgfXE
	 //WNmXt5GLfyOZ6451+co3MzOSBARp6MPgP9T+jtUAF/msmacVv8bvuf1YVvl4k2idWII
	 pfAg/wSNEmgIqFY4OEdp3HEteQs27mDvrGSscadeY754vYOxX/KcMgWlB+E3NS9WsDGMz
	 LqUCiKeTQcwPAVs6tgaqHJI3kG86oyN+DsUShvflKUUEiTuKLse194miLPDHxzjzrow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f8bp/pu+KRekC11/25x/u8ZtA/jI393Qjyz/NHRjC/c=;
	b=qDKmFlHFy4+gZCmshIXus1g03Yso3LEilPaqAonx8MSlVAFJKC8IS2nIN9A4leTdZDnH
	 9d9NpAKnq5YAoL052nA4BZVlIovToaEuQSk9vsKzXpVnOZixIUaQX0IUBETOEJd8tDrxV
	 73cM4zrVgPfVMiadCsbj0mTThbBQx5xgzICbgRlEijlgVv8lK9LLs3TtDLvNk5vgMISXj
	 3c/WBtgP3g4Amgw3nMqOnCv3nvLebW+tzMvZe4l+Qo9mlBilGzmNmv7XjbIuVsE6exuKU
	 vlb2vJtOt1SsCIrpiIf0OBZsCdIND1DRyA0qx9X+2NhYgGytehFOJ88tEoOcnPj2VvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3xvXbw7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E453606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3xvXbw7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A86281F000D9;
	Mon, 21 Dec 2026 08:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842109;
	bh=f8bp/pu+KRekC11/25x/u8ZtA/jI393Qjyz/NHRjC/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A3xvXbw7eDPfcGM7aYGAFv3avXkGjMpRNO1eDNSkfsHCJGax+bMXNmnm5asjNptcM
	 gaRmJbKO0rOBGUnpUZ8ZD3wrt7fu4jS7JP7P6BuunFwJm9vo29TaQV1gib6M5CcyX2
	 YY7O/cRjpprgi+RIuPT/PCIjQ7oKm+83MomKF03MbkKGfFIb996YO6pPBzy7u5qPqB
	 O7FXZSPXQWbg4+vrkvABNiMHHx2EyC/Vd2qX2AUM+rS8tM80pB+xGZz+u9jSilxL8h
	 QoNM+4DxsNsPDErJJ6v/SBda+z7HLaUfeH04vKe/uh9CG1/kSzkaCEldtSogkpq3uc
	 TSkwzUgbnV9xg==
Message-ID: <sashiko-outbox-281222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/5] ntfs: do not hold mrec_lock while readdir copies
 names to user space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v4-5-39397c0bd435@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
 <20261221-ntfs-metadata-folio-nofs-v4-5-39397c0bd435@proton.me>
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
Date: Mon, 21 Dec 2026 08:35:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ntfs: FORTIFY_SOURCE field-spanning write warning in
  ntfs_readdir_copy()
- [Medium] ntfs: infinite loop in ntfs_readdir() on duplicate or
  out-of-order keys
- [Medium] ntfs: unconditional 32 KiB buffering in ntfs_readdir() for
  count =3D=3D 0
- [Low] ntfs: ntfs_readdir_fill() treats exhausted actor->count as
  INT_MAX
--

commit 141ae9dacc89d266814df8b98beddc82c5614a51
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not hold mrec_lock while readdir copies names to user space

This commit splits ntfs_readdir() so that directory entries are copied into=
 a
staging buffer of up to 32 KiB while holding mrec_lock, and then emitted
after dropping the lock along with reparse point d_type lookups.  It repeats
in batches until dir_emit() stops or the end of the directory is reached.

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 76a3d40bb8f50..7327728eba4c5 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c
[ ... ]
> @@ -596,89 +597,96 @@ u64 ntfs_lookup_inode_by_name(struct ntfs_inode *di=
r_ni, const __le16 *uname,
>  }
> =20
>  /*
> - * ntfs_filldir - ntfs specific filldir method
> + * struct ntfs_readdir_name - a name that ntfs_readdir_copy() copied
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
[ ... ]
> +	rn->key_length =3D struct_size(fn, file_name, fn->file_name_length);
> +	name =3D (u8 *)&rn->key + rn->key_length;
[ ... ]
> +	memcpy(&rn->key, fn, rn->key_length);

[Severity: High]
Will this memcpy() trigger a CONFIG_FORTIFY_SOURCE field-spanning write
warning on every non-empty directory entry?

struct file_name_attr is 66 bytes plus its flexible array file_name[], so
__member_size(&rn->key) evaluates to 66 while rn->key_length is at least 68
for any non-empty name.  Under CONFIG_FORTIFY_SOURCE, fortify_memcpy_chk()
fires fortify_warn_once(), which panics kernels running with panic_on_warn=
=3D1.

Copying the fixed header and file_name[] separately, or using
unsafe_memcpy() as ntfs_ie_add_filename() in fs/ntfs/index.c does, would
avoid the warning.

[ ... ]

> @@ -752,64 +793,30 @@ static int ntfs_readdir(struct file *file, struct d=
ir_context *actor)
[ ... ]
> +	/* The room left in the user buffer. */
> +	int room =3D actor->count > 0 ? actor->count : INT_MAX;

[Severity: Low]
Can room become INT_MAX on the next loop iteration after a bounded user
buffer is completely filled?

filldir64() decrements ctx->count to 0 while returning true when an entry
fills the exact remaining space.  If that coincides with a staging buffer
boundary, the next ntfs_readdir_fill() sees actor->count =3D=3D 0 and buffe=
rs a
full 32 KiB batch plus MFT readahead only to discard it on dir_emit().

Tracking whether actor->count was positive on entry to ntfs_readdir() would
distinguish an unknown buffer size from an exhausted one.

[ ... ]

> @@ -1053,19 +1047,100 @@ static int ntfs_readdir(struct file *file, struc=
t dir_context *actor)
[ ... ]
> +static int ntfs_readdir(struct file *file, struct dir_context *actor)
> +{
> +	struct ntfs_inode *ndir =3D NTFS_I(file_inode(file));
> +	struct ntfs_file_private *private;
> +	u32 size =3D NTFS_READDIR_MAX_BUF;
[ ... ]
> +	/* A copied name is about four times as large as its struct dirent. */
> +	if (actor->count > 0)
> +		size =3D clamp(4ULL * actor->count, NTFS_READDIR_MIN_BUF,
> +			     NTFS_READDIR_MAX_BUF);

[Severity: Medium]
Does defaulting to NTFS_READDIR_MAX_BUF when actor->count =3D=3D 0 over-buf=
fer
for in-kernel callers that stop early or use a small buffer?

nfsd_readdir_open() leaves ctx.count =3D=3D 0 while nfsd_buffered_filldir()
takes only PAGE_SIZE per call, and ksmbd_vfs_empty_dir() stops on the first
non-dot entry.  Filling 32 KiB up front converts ~240-300 names and runs
synchronous MFT readahead before dir_emit(), amplifying NFS work 2.4x-3x.

Starting with a smaller fill cap on the first iteration when
actor->count =3D=3D 0 and ramping up to NTFS_READDIR_MAX_BUF on subsequent
iterations would keep full batching for full-directory scans without
penalizing early-stopping callers.

[ ... ]

> +	/* Some callers call only once, so go on until @actor stops or the end.=
 */
> +	do {
> +		used =3D ntfs_readdir_fill(file, actor, buf, size, first);
> +		if (used < 0) {
> +			err =3D used;
> +			break;
> +		}
> +		first =3D false;
> +		private =3D file->private_data;
> +
> +		for (i =3D 0; i < used; ) {
[ ... ]
> +		}
> +		actor->pos =3D private->curr_pos;
> +	} while (!private->end_in_iterate);

[Severity: Medium]
Can this loop spin forever on a corrupted directory index with duplicate or
out-of-order keys?

When buf fills, ntfs_readdir_fill() saves the boundary key and leaves
private->end_in_iterate false.  The next iteration resumes via
ntfs_index_lookup(private->key, ...) and sets ie_pos =3D private->curr_pos,
which equals actor->pos and bypasses the ie_pos < actor->pos check.

Because ntfs_index_entries_inconsistent() does not enforce key ordering or
uniqueness, a boundary key that collates equal to or earlier than a prior
entry in the batch makes ntfs_index_lookup() jump back and re-copy the same
batch indefinitely.

For single-shot iterate_dir() callers whose actor does not cap entries or
check signal_pending(), such as ksmbd's __caseless_lookup() when the target
name is absent, this spins forever in the kernel while holding the
directory's i_rwsem shared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ntfs-metad=
ata-folio-nofs-v4-0-39397c0bd435@proton.me?part=3D5
