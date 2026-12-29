Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527506;
	b=Ui5GSqsMNjC3+WxFV1xoYtYBvMybp8vIUeSvartvRrAsyMVytNemIe91lIKsh/EAMtnM
	 H3C+BDWf4Bs6RITAtaXis1XUdsoP703a1aFhm2SW55fwngbC8dJNOdJDh7csERAxJFVgM
	 fYQf0LzXbAoJi5AKLL4SmcCC+V/nJRCwvcrIZ87Kpk2jmLbOXvK/vzmkaw3OQReNFEjnl
	 kWqDWoFurI6O58c6l4P5XI9LJ/mBs0LzFmS/z2CoKSWFfbxawlc+ReMEi6qWu07ijl9zO
	 oQGrr5uSL+DfqDGviqzjoH+fI90KbMI1xX+0GBHGA5eDZrj3JSUTjNL1l9PUCJsLvew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mR7Jtl6KT3qS6dxUHsQpUBkma0C01P+bKkgedjTPU0Y=;
	b=dtGqJCAcgaP7SK+CEUrtzRo+pX1bl/aE95z9QQSbxFuCa9KdAwVizx5tmnP3VdyvhWuL
	 xv6e0WxZj4rx5120O7lcDa7YWunWX7ChgpIU8mfja7sYtK6dZP6wubhbXDZJP399aABb2
	 4GkEiINaglIHi+zJmKuhbcHb8PLrX0FAwdTB8OAq0UG9RjYOwRDZNQjiXZ2LzrkxpvUVQ
	 Jq8ifjk7w6g3ZlLbqW2PkXhidTH03RgLWFwRuuVfYztaXYaaJAgc9EMVoS8KMlW5Ox0gE
	 jDdEfU9X5IrBgK6pax/12DM18S1m8E6Q9ZEj5OLKCVQNAcCF2hZv0UBjxS+0U70tq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jueuO+D6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BDE606A683
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 06:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jueuO+D6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B96F1F000DB;
	Tue, 29 Dec 2026 06:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798527506;
	bh=mR7Jtl6KT3qS6dxUHsQpUBkma0C01P+bKkgedjTPU0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jueuO+D6wCZ8LorCRMVYJdbG/Gr7UmZmJ1XsoIAowbZcT/8vi+C4/0yfqeLBE12jW
	 35izWx5RV0GEgXqhIlC/W253j2b/DhYnlLAfrOLnid7zAF4poqGXl7TB0hUQdQ9Wc8
	 YLSsSzGqlGozBciAxSrOnCnYpkbLvd803iHP3NixtDnxX9V8yH1rJ/ewHqs+Y9Gizp
	 jF8aSA+lHd/cBju09H5YfZ845g+nPxZiEC/pKgjqVgiwXpjgXY0M/mlaIDxs8ZAnUC
	 ERKIT5RitRJdOZhznhi/niznoVRDIaenxrz4/Wv/C27U7VHobhVeIRlUzucOZL6K5z
	 6jNw+Ahx2b6ZA==
Message-ID: <sashiko-outbox-291225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] ntfs: take the runlist lock in the
 make_non_resident error path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261229064620.1342428-2-zenghongling@kylinos.cn>
References: <20261229064620.1342428-1-zenghongling@kylinos.cn>
 <20261229064620.1342428-2-zenghongling@kylinos.cn>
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
Date: Tue, 29 Dec 2026 06:58:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: lockdep same-class recursion in
  __ntfs_attr_make_non_resident()
- [Low] ntfs: dead NULL store locked in __ntfs_attr_make_non_resident()
  error path
--

commit 4258061100f7a95a818bf8fdde3a5c9ebe0bde40
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: take the runlist lock in the make_non_resident error path

This commit wraps the ni->runlist.rl =3D NULL assignment in the err_out path
of __ntfs_attr_make_non_resident() with down_write() and up_write() on
ni->runlist.lock.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index c9e5e06a3fc72..873f78a0efa14 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -2370,7 +2370,9 @@ static int __ntfs_attr_make_non_resident(struct ntf=
s_inode *ni, const u32 data_s
>  		ntfs_attr_put_search_ctx(ctx);
>  	if (m)
>  		unmap_mft_record(base_ni);
> +	down_write(&ni->runlist.lock);
>  	ni->runlist.rl =3D NULL;
> +	up_write(&ni->runlist.lock);
> =20
>  	if (err =3D=3D -EINVAL)
>  		err =3D -EIO;

[Severity: Medium]
Can taking ni->runlist.lock unconditionally at err_out trigger a lockdep
recursive-locking warning on early error paths?

Write paths like ntfs_non_resident_attr_expand() hold
locked_ni->runlist.lock (default class) while updating the attribute list.
When the base MFT record is full and resizing AT_ATTRIBUTE_LIST fails with
-ENOSPC, ntfs_resident_attr_resize() tries another resident attribute:

ntfs_non_resident_attr_expand()
  down_write(&locked_ni->runlist.lock)
  ...
  ntfs_attrlist_update_locked()
    ntfs_attr_truncate_i_locked()
      ntfs_resident_attr_resize()
        __ntfs_attr_make_non_resident(NTFS_I(tvi), ...)
          ntfs_cluster_alloc()                  /* returns -ENOSPC */
          err_out:
          down_write(&ni->runlist.lock)         <-- same lockdep class

__ntfs_init_inode() only assigns attr_list_rl_lock_class to
AT_ATTRIBUTE_LIST inodes, so other NInoAttr(ni) inodes keep the default
runlist.lock class.

Previously, early failures like -ENOSPC from ntfs_cluster_alloc() jumped
to err_out without taking ni->runlist.lock.  With this patch, they hit
lockdep's same-class recursion check and disable lockdep for the rest of
the boot.

Dropping the redundant NULL store avoids the new acquisition here, and
giving other NInoAttr inodes a separate runlist.lock lockdep class would
address the underlying class collision.

[Severity: Low]
Is the ni->runlist.rl =3D NULL assignment at err_out still needed at all,
instead of wrapping it in ni->runlist.lock?

__ntfs_attr_make_non_resident() returns -EINVAL up front if
NInoNonResident(ni) is already set, so ni->runlist.rl is NULL on entry.
The only assignment to ni->runlist.rl happens after all error checks,
right before returning 0.

Every path reaching err_out already has ni->runlist.rl =3D=3D NULL, so this
causes rl_err_out to drop and immediately re-acquire ni->runlist.lock to
write NULL over NULL, and will also bump the runlist change counter on
no-op error paths once the later patches land.

Removing the dead ni->runlist.rl =3D NULL store achieves the same invariant
without the extra lock cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229064620.1342=
428-1-zenghongling@kylinos.cn?part=3D1
