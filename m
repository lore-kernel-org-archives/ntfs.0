Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635745;
	b=UL33uV81ggIPp06nOQSem8afn78EAaIGUXJ2jOgEEKasW6RLxDEUkrZBYgP//d9paSpn
	 x82PvU7aqvd0ryA9wYjcbYAPfmg0dZ86SNXOMG2NkpPLa8J4ZYqO/u4vc9qZ2zm7gr0W2
	 m9q/ulQxUget64Aeu5VtvGxVIdMpRrN2GRZv2/IfdLPEvzlzqFy0+ThyoC4pCx0kztCt6
	 lbTB5QzZNa/pcT0s3tYTnMB0TNdVr4vqh2KXyoRXw4FeZQ8CyHsNCp/o2ierE3lwZu3oV
	 dOBWFyPgyE8PwqvheZJW6/bCM7QzFzXB9ItLfwjPlSOxH9ZhSEm94i3ff++9KDll2pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GUUiJO/fYT5jMC5upuFEOlah+y+aJEPettLZiHv9K4w=;
	b=oULElT1b3t2HLyIfIzrvJ6atvNP/OlC0SomEDg2Qc5OhnWI0VtowzXZQX475cUbAs96H
	 VhHt64pWjH1c95vN6/vhN5GBK5G8lWlGcrMBQ90r/n65rRyXJ9m9N9Q5xDcwv6AfJX/wh
	 UoVabIb8u3SkEIZWUEF1JZrsxQCMHT5NUb9Li5eeuQCVON5wFhK2IEhVL4SHOMsfGoWku
	 enSyXg2v9mN5qVc8f6ZarYQAtq4kLMS8JufPieJXyegDI9mjxhqmwftSOfVYxYndPCqlv
	 zmxQj2A0qclzhe+gOAgpcH2aTq0Ckb8JzIzuml/BEXogwn8LhQxfIWcmonZT5rkMNow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gqr1ZUFe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44135606A31F
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 13:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gqr1ZUFe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78E21F000D9;
	Wed, 30 Dec 2026 13:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635744;
	bh=GUUiJO/fYT5jMC5upuFEOlah+y+aJEPettLZiHv9K4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gqr1ZUFejar5dvJm7vOyujbfVA5RkGSgfBuVy2IVbVvThnGp6VD1ufoZd4Cl8IU2f
	 ANL+PJGL9hER3T5gugzZZEnzixaP9m3KL1vaANqFH38NmytpknJengqjZhJZupBPq+
	 mcxRrBICwyERQ/YXKQ28qIerbnlSUyMOLlA9AKzYT4HQkqPNbkmBLzPtER1fy00S40
	 DfrRMFX1aDetWL3smzP98qT+jl2v2/CJ3IDxulLhqnQkg9yX/gUOMq/B/fsLHdTBy0
	 1SDB16/c3NCSzHf+iQgJ/Be6HLzou98UpanlQE/wx2Io7sc0bH8oU/MF8B7IMPjN/c
	 xSEO5lIyGs1kA==
Message-ID: <sashiko-outbox-292838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: lock named streams and base inodes in rename
 order
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261230124455.50054-1-linkinjeon@kernel.org>
References: <20261230124455.50054-1-linkinjeon@kernel.org>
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
Date: Wed, 30 Dec 2026 13:02:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: blocking O_APPEND stream writes take base i_rwsem
  unconditionally
- [Medium] ntfs: preserved dir set-ID bits break IOCB_NOWAIT and setattr
  fast path
- [Medium] ntfs: unlocked mtime/atime update in ntfs_rmdir() races with
  stream writes
--

commit 1380498fd721f81346f9eb27c71f8c83f0f09a1c
Author: Namjae Jeon <linkinjeon@kernel.org>

ntfs: lock named streams and base inodes in rename order

This commit aligns named-stream and base inode locking with VFS rename
order to avoid deadlocks, and moves base inode timestamp updates under the
MFT record lock so stream writes and unlink do not need the base i_rwsem.

[ ... ]

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index ab3cf142a0055..6a09d040f7a83 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -1121,8 +1137,14 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, s=
truct iov_iter *from)
>  	if (iocb->ki_flags & IOCB_NOWAIT) {
>  		if (!inode_trylock(vi))
>  			return -EAGAIN;
> -	} else
> +	} else if ((iocb->ki_flags & IOCB_APPEND) &&
> +		   ntfs_inode_is_named_stream(ni)) {
> +		/* Keep the append offset stable through privilege removal. */
> +		ntfs_stream_lock_pair(vi);
> +		base_lock_held =3D true;
> +	} else {
>  		inode_lock(vi);
> +	}

[Severity: Medium]
Does this need to acquire base_vi->i_rwsem on every blocking O_APPEND write
to a named stream even when no privileges need to be removed?

When base_vi is a directory or has a lower address than vi,
ntfs_stream_lock_pair() takes base_vi->i_rwsem exclusively before waiting on
vi->i_rwsem.  If another thread holds vi->i_rwsem across stream I/O or
truncate, the waiting append writer holds base_vi->i_rwsem for the entire
duration, stalling concurrent directory operations on a base directory or
I/O on a base regular file.

Only acquiring the lock pair when privilege removal is actually needed, or
removing privileges before sampling i_size as ntfs_fallocate() does, would
keep base_vi->i_rwsem out of the common append path.

[ ... ]

> diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
> index e3e745556ce78..05b22bcab55de 100644
> --- a/fs/ntfs/named_stream.c
> +++ b/fs/ntfs/named_stream.c

[ ... ]

> +/* VFS chose the set-ID bits from the cached stream mode. */
> +static unsigned int ntfs_stream_setattr_flags(const struct mnt_idmap *id=
map,
> +					      struct inode *base_vi,
> +					      unsigned int valid)
> +{
> +	bool kill_privs =3D (valid & ATTR_FORCE) &&
> +			  (valid & (ATTR_KILL_SUID | ATTR_KILL_SGID | ATTR_KILL_PRIV));
> +
> +	if (valid & (ATTR_KILL_SUID | ATTR_KILL_SGID))
> +		valid &=3D ~ATTR_MODE;
> +
> +	/* Directory SGID controls group inheritance for new children. */
> +	if (S_ISDIR(base_vi->i_mode))
> +		return valid & ~(ATTR_KILL_SUID | ATTR_KILL_SGID);

[Severity: Medium]
Does preserving S_ISGID and S_ISUID on directory base inodes cause
file_remove_privs_flags() to re-trigger on every write to a directory
stream?

ntfs_read_locked_attr_inode() and ntfs_stream_inode_refresh() still copy
base_vi->i_mode onto the S_IFREG stream inode and overwrite vi->i_flags
(clearing S_NOSEC).  On a named stream of a setgid directory (e.g., mode
02775), ntfs_file_modified() refreshes the stream inode right before
kiocb_modified() calls file_remove_privs_flags(), so callers without
CAP_FSETID always see set-ID bits to drop.

As a result, IOCB_NOWAIT writes to such streams fail with -EAGAIN forever,
and every blocking write and fallocate() re-enters ntfs_stream_setattr() to
take the base directory's i_rwsem exclusively for a no-op.  Masking off
S_ISUID and S_ISGID when mirroring a directory's mode onto its stream inode
would avoid this.

[ ... ]

> diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
> index 8d9dc955999ed..3a6d316e45aae 100644
> --- a/fs/ntfs/namei.c
> +++ b/fs/ntfs/namei.c

[ ... ]

> @@ -1206,7 +1207,14 @@ static int ntfs_delete(struct ntfs_inode *ni, stru=
ct ntfs_inode *dir_ni,
>  	}
> =20
>  	ntfs_attr_put_search_ctx(actx);
> -	if (need_lock =3D=3D true) {
> +	if (need_lock) {
> +		if (!S_ISDIR(VFS_I(ni)->i_mode)) {
> +			struct inode *dir =3D VFS_I(dir_ni);
> +			struct timespec64 now =3D inode_set_ctime_current(dir);
> +
> +			inode_set_mtime_to_ts(dir, now);
> +			inode_set_ctime_to_ts(VFS_I(ni), now);
> +		}
>  		mutex_unlock(&dir_ni->mrec_lock);
>  		mutex_unlock(&ni->mrec_lock);
>  		if (link_count_zero)

[Severity: Medium]
Does skipping S_ISDIR here leave ntfs_rmdir()'s timestamp update racing
with concurrent stream writes on the directory?

ntfs_check_empty_dir() only inspects $I30, so rmdir() can run on a directory
that still has an open named stream, and ntfs_cleanup_deleted_inode() does
not wait for in-flight stream operations.  Because ntfs_stream_update_base_=
time()
now synchronizes on mrec_lock instead of i_rwsem, its lockset is disjoint
from ntfs_rmdir()'s update after ntfs_delete() returns:

CPU0                                CPU1
ntfs_rmdir()
  ntfs_delete()
    ...
    mutex_unlock(&ni->mrec_lock)
    ntfs_cleanup_deleted_inode()
                                    ntfs_stream_update_base_time(ni)
                                      mutex_lock(&ni->mrec_lock)
  inode_set_mtime_to_ts(vi, ...)      inode_set_mtime_to_ts(base_vi, ...)
                                        <-- data race on i_mtime

This causes a data race on vi->i_mtime_sec and vi->i_mtime_nsec, and can
leave torn or overwritten timestamps visible to fstat() on the open stream
fd.  Updating vi's timestamps under ni->mrec_lock in ntfs_rmdir() or
ntfs_delete() would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230124455.5005=
4-1-linkinjeon@kernel.org?part=3D1
