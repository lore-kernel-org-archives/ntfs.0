Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498938;
	b=UhUgAra/LdwT04lroYv5YSyRNMoAiw6G24Pv/mbOyPKjeufdjfE53/uuK80MsqxBkiLW
	 NWmKyavXl7+0oBDDmbv2hUG7f8k+e3zILIP1JTR0N9jzu39LNfxUwkTJ9EGlc+Ji9rYP/
	 eR4IYDLUv3WTfP67NOy3rHwFrS5Y5m0t3TZRD/8o0Hqi2oskqyBQUT4pdxfPSOG7PEfjI
	 1KSzJg8veb4VSGKFOrdSiZYI8D/BPnLNWZeBLEKq0l8CPEig9toVvHWSfNeJnkndeAC4t
	 uQKD0BaJYgfN5IWjDdbZJVg6GdUe7P63hKSU1oM1fKM77o+my9TpMs9TFtj4FdPnirg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498938;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i3Iyo9axgJss4C13Y0GIOxLHOwqfrxXtiBcq9mCTzJ4=;
	b=w0m+0J/a+G+vUDOKK2cugYmPGxz08mwbeSBcrxKfFIbyiVameBBl61gFi0RBf5yKJxYA
	 LeRQ1zVWyT3Z6EJe868f4E53KLOIBXONV2xDuStVlrL37GQPmabX+YV7lgVw2oT3/TrAK
	 MvWeUx2SN3SpcvueJAppA4/wu2Tmwy8iORpct6a0PhIZySharWjZp8CfqLjzblljGCZNi
	 EFDDUBWfmsMdH3HMFGZrSkFJn+0s1IujY8WadcOXTpGxVgQhfXvHlkdmbaUw2QzIXvg57
	 hJbA4D+Nkd/fO1ewfZuWnByyvxt2fj8VzSHnL2NmQZvfrdE/NgLSxECc1kj/5dqArHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=da09shnA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD180606A32C
	for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 09:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=da09shnA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF4D1F00936;
	Thu, 17 Dec 2026 09:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498938;
	bh=i3Iyo9axgJss4C13Y0GIOxLHOwqfrxXtiBcq9mCTzJ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=da09shnAlpS7BdkdsMmmjd3bTmY9NoaoaiFE9tBdqUk/CyLz3G+MXNKzpObn8uwJn
	 I/136C9vDwKWcyFJW/9mKQcZa47p3sGkuSYikZjoOUCifoCzYv/KhStyTjtfGgIwW0
	 bRNBCm1xrqwk7rh9E4pDwPJIjtnztIyOqEYhcx+qXhmDX1k6henK3Uq0apCv+tcEQF
	 FFccsJUVnojSQ7YNhxC7kxq68CwHUHLsa3Uim7h8i85GsE0B9S62FscRjbuZx/1DTN
	 lfcWnpTDp/9oUVxJl4Ogw8kWQ4ZbRcPB6gb3+vlXqkw/yarOhjFlYRDHib2xQN18+j
	 EqHa71Zim5mIw==
Message-ID: <sashiko-outbox-274874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/7] ntfs: roll back the size update when the
 attribute lookup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261217085822.1713956-3-zenghongling@kylinos.cn>
References: <20261217085822.1713956-1-zenghongling@kylinos.cn>
 <20261217085822.1713956-3-zenghongling@kylinos.cn>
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
Date: Thu, 17 Dec 2026 09:15:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: stale i_size and missing writeback sync in
  ntfs_inode_rollback_enlarge()
--

commit 5cf1e812e47aecbf52d5af6575e87df06f15bc1d
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: roll back the size update when the attribute lookup fails

This commit rolls back the attribute size expansion in
ntfs_enlarge_attribute() when the follow-up ntfs_attr_lookup() fails.
Resident attributes are shrunk in place under mrec_lock, while non-resident
attributes defer the rollback to ntfs_inode_rollback_enlarge() after
mrec_lock is released.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..7ed359114a04d 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -4109,6 +4147,54 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(s=
truct inode *vi,
>  	return ret ? ret : written;
>  }
> =20
> +/* Undo the deferred size update like ntfs_write_rollback() does. */
> +static void ntfs_inode_rollback_enlarge(struct inode *vi,
> +		struct ntfs_inode *mrec_ni, s64 new_data_size,
> +		s64 old_data_size, s64 old_alloc_size)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(vi);
> +	bool stream =3D ntfs_inode_is_named_stream(ni);
> +	unsigned long flags;
> +	s64 current_data_size;
> +	int rollback_err =3D 0;
> +
> +	if (stream)
> +		truncate_setsize(vi, old_data_size);
> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	current_data_size =3D ni->data_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	if (current_data_size =3D=3D new_data_size) {
> +		/* Free only what the write allocated. */
> +		s64 keep =3D max(old_data_size, old_alloc_size);
> +
> +		if (ni->allocated_size > keep)
> +			rollback_err =3D __ntfs_attr_truncate_vfs(ni, keep,
> +					keep);
> +		if (!rollback_err && ni->data_size !=3D old_data_size)
> +			rollback_err =3D ntfs_attr_set_data_size(ni,
> +					old_data_size);
> +	}
> +	mutex_unlock(&mrec_ni->mrec_lock);
> +	if (rollback_err) {
> +		/* The sizes may be inconsistent now. */
> +		read_lock_irqsave(&ni->size_lock, flags);
> +		current_data_size =3D ni->data_size;
> +		read_unlock_irqrestore(&ni->size_lock, flags);
> +		i_size_write(vi, current_data_size);
> +		NVolSetErrors(ni->vol);
> +		ntfs_error(vi->i_sb, "Failed to roll back the size update: %d",
> +				rollback_err);
> +	} else if (current_data_size !=3D new_data_size) {
> +		/* A concurrent write took over the extension. */
> +		i_size_write(vi, current_data_size);
> +	} else if (!stream) {
> +		/* No folio was dropped. */
> +		i_size_write(vi, old_data_size);
> +	}
> +}

[Severity: Medium]
Can ntfs_inode_rollback_enlarge() free clusters that concurrent writeback is
still writing to for an internal attribute?

On a volume with cluster_size smaller than PAGE_SIZE, an internal (!stream)
attribute can have a dirty tail folio straddling old_data_size.  This can
come from an earlier buffered write, or from ntfs_attr_truncate() itself
when __ntfs_attr_make_non_resident() converts a non-empty resident attribute
and dirties folio 0.  Because internal attributes have ni->type !=3D AT_DAT=
A,
ntfs_non_resident_attr_expand() allocates real physical clusters and raises
vi->i_size to pos + count, while mrec_ni is ni itself.

CPU0                                CPU1
ntfs_inode_attr_pwrite()
  ntfs_enlarge_attribute()
    /* i_size =3D pos + count,
       clusters allocated */
  mutex_unlock(&ni->mrec_lock)
                                    ntfs_writepages()
                                      iomap_writeback_handle_eof()
                                        i_size_read(vi) /* pos + count */
                                      ntfs_writeback_range()
                                        mutex_lock(&ni->mrec_lock)
                                        /* maps clusters past keep */
                                        mutex_unlock(&ni->mrec_lock)
                                      /* submits async write bio */
  ntfs_inode_rollback_enlarge()
    /* skips truncate_setsize() */
    mutex_lock(&ni->mrec_lock)
    __ntfs_attr_truncate_vfs(...)
      ntfs_cluster_free(...)        <-- frees clusters under in-flight bio
    mutex_unlock(&ni->mrec_lock)
    i_size_write(vi, old_data_size)

__ntfs_attr_truncate_vfs() calls ntfs_non_resident_attr_shrink() with
pagecache_truncated set to true, so it does not truncate folios or wait for
writeback before freeing those clusters.  If another allocation reuses the
freed clusters, the in-flight bio overwrites the new owner's blocks.

Even if CPU0 acquires ni->mrec_lock first, vi->i_size stays at pos + count
until after mutex_unlock(&ni->mrec_lock), so concurrent writeback can map
past the truncated runlist, hit LCN_ENOENT, and fail writeback of the dirty
folio with -ENOENT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217085822.1713=
956-1-zenghongling@kylinos.cn?part=3D2
