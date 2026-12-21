Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843264;
	b=XYENJdZa+Ly49Rl+anx6oskV+9FNGLDDlg2rNtsGAvrp4UNI6kVkzIqFYp+BtlLzGPTz
	 pAEKkz5l6M6osrSnsYt4NqigjINY1N0+T1lljHyMeKRG5s2j/tk9lLNkivQ1m46v/wOx1
	 ahxE9IuShbEXvU+bCbxZd2yWM4GVsPxCIK0ID2Vx35vUjwczcpKAs3HpSqYOrIc1Au+oc
	 k1hR0M6G5mKtqPe/9Yxcz6bWn34FV1fSf29dlDYNO58S7bKIbYUTSgxcrAR9z5OCO6qzA
	 OvbrCCJQXco+hgnlO30xgXvwcs9QBPuuL+IWcbnmGMeDVgQwMoKbBDJA8uDeBScUs+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F9qaz9+KW/ot/FgUmG9wd1uAxQCA2PEIezuQOTiwTZw=;
	b=zpsXjF3W60nOC8RzlgQ1a3hL5rCqVCPhDypfx/U/hQpabaNbcCVWfdl3Z938wX3W88WQ
	 jR2ZZHYE0LA5J0VSaJvK7l1gXiMn3S9rBQnLX8iQt4p2yt0TNaZ8b4qXN/ffnZIUc5oCB
	 W8PcQ82XTnIgjZ2by0oAMN22tmGRBlEl2cqgTIAbUPtxPk9EzWYmgA7LX2KWpHNgHhCQJ
	 eDcWyelqbrGeFV/rkMcWH2uLZkWt2fwZRNsx0xIseReYMYCn4P0fT0xLrN8cd4FgIX35S
	 cDxNrvLDl6sk6gio0lyUFmEpeM67F54XlxAqfFy0uSqrGZ2xC7IVe/3Y5P7mcYy6DzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvMzQT6p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F7A606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvMzQT6p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679041F000D9;
	Mon, 21 Dec 2026 08:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843264;
	bh=F9qaz9+KW/ot/FgUmG9wd1uAxQCA2PEIezuQOTiwTZw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WvMzQT6pe0PlXuwmirAmU1nVabdLnDYo9jpn8hs1YCc7JmyFIWBHd5ECfsuCNhd4y
	 LViJxc/Okc8LWRBTgV1iJsKkJUepxE1iAh9maCopv5sgE052ylqWwkXGMhqoha9SUa
	 i/hpS6IGwuxzlmKF+iFVL73GvI/hKRn1+fvTbZ9V/bjXha5n59AfuBsudg1ZgB38nv
	 b8zy6Myj9unvUizPT3lEBVugrdIqRjQDLHteGKWuHqpC3uQSZeCQx1JiKGys/4h/q6
	 W/IPBm9U/C/yYGMtGkCzo1brVwwDDLhyC0WMvXMfZsVDWA24TJlVmChgdKiOSQzwB8
	 u+ZvxMWSfK1Xg==
Message-ID: <sashiko-outbox-281280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 6/6] ntfs: share the size trim between the write
 path rollbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221083243.603671-7-zenghongling@kylinos.cn>
References: <20261221083243.603671-1-zenghongling@kylinos.cn>
 <20261221083243.603671-7-zenghongling@kylinos.cn>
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
Date: Mon, 21 Dec 2026 08:54:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: named-stream i_size desync in
  ntfs_inode_rollback_enlarge()
--

commit 8332076c0394cf82a13eac3b5dfe4e807daaa06c
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: share the size trim between the write path rollbacks

This commit extracts the non-resident attribute size-trimming logic shared
by ntfs_write_rollback() and ntfs_inode_rollback_enlarge() into a new
ntfs_attr_trim_size() helper and makes ntfs_attr_set_data_size() static.

[ ... ]

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index dd994f5aaee38..93a613bc74d68 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -4194,13 +4194,8 @@ static void ntfs_inode_rollback_enlarge(struct ino=
de *vi,
>  	read_unlock_irqrestore(&ni->size_lock, flags);
>  	if (current_data_size =3D=3D new_data_size &&
>  	    current_init_size =3D=3D old_init_size) {
> -		/* Free only what the write allocated. */
> -		if (ni->allocated_size > keep)
> -			rollback_err =3D __ntfs_attr_truncate_vfs(ni, keep,
> -					keep);
> -		if (!rollback_err && ni->data_size !=3D old_data_size)
> -			rollback_err =3D ntfs_attr_set_data_size(ni,
> -					old_data_size);
> +		rollback_err =3D ntfs_attr_trim_size(ni, old_data_size,
> +						   old_alloc_size);
>  	}
>  	if (rollback_err) {
>  		/* The sizes may be inconsistent now. */

[Severity: Medium]
Can ntfs_inode_rollback_enlarge() leave vi->i_size desynchronized from
ni->data_size for a named stream?

Right above this hunk (introduced in commit "ntfs: roll back the size
update when the attribute lookup fails"), a named stream lowers vi->i_size
without writing back its partial tail folio, then aborts before
ntfs_attr_trim_size() if filemap_range_has_writeback() returns true:

fs/ntfs/inode.c:ntfs_inode_rollback_enlarge() {
	...
	if (stream) {
		truncate_setsize(vi, old_data_size);
	} else if (NInoNonResident(ni)) {
		if (filemap_write_and_wait_range(vi->i_mapping, keep, LLONG_MAX))
			return;
	}

	mutex_lock(&mrec_ni->mrec_lock);
	if (filemap_range_has_writeback(vi->i_mapping, keep, LLONG_MAX)) {
		mutex_unlock(&mrec_ni->mrec_lock);
		return;
	}
	...
}

When a non-empty resident named stream (0 < old_data_size < PAGE_SIZE) is
converted to non-resident and ntfs_attr_lookup() fails, old_alloc_size is
0 so keep equals old_data_size.  __ntfs_attr_make_non_resident() runs with
sync =3D=3D false for named streams and dirties folio 0 via iomap_dirty_fol=
io().

filemap_range_has_writeback() scans from keep >> PAGE_SHIFT and treats
dirty, locked, or writeback folios as active writeback, so it returns
without trimming or restoring vi->i_size.  That leaves ni->data_size and
on-disk data_size at new_data_size while vi->i_size stays at old_data_size.

Later reads then see the smaller i_size, and a smaller write between
old_data_size and ni->data_size skips truncation and jumps vi->i_size to
the stale new_data_size.  Should the early return either be skipped for
named streams or restore i_size_write(vi, ni->data_size) before unlocking?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221083243.6036=
71-1-zenghongling@kylinos.cn?part=3D6
