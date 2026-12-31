Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728716;
	b=LSCn+pgV5hfXTbem+mqhTekj/IbzkGHTtFJD+Q3awAA7tMxmliXikYOzjmrYZ3qLtZBh
	 +SEO+DnyjZKWATcTcQ58P9qIfT582u7xhIAmv/Q/AJa53geYj/xEauQhj29ZVzHJZTrHt
	 FiFG8td6tplsQJU+Fww06bqAddBRyau8GAJLe/Rpw+U8ctrzrnKRtCdEFwKSLkGO/8mVS
	 CgCy7wNGrtNVOFjwhgbBM/LadfcfDJcK2fSGlRLW3uuSvgUSzZmhL9HmpRY3gpvQ6GOmA
	 /Kwt52hoO/sKXJ5bz5uTT5BKzrHbEvTwHxoa6+KQTUYCjWNcCjhG0il+07HesoXrhMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bXaXdplgdbgdi89xNOaPdawFQjGm31Z7iYCJ//IcSO0=;
	b=ayqtbMex39joDEGhFhiU9DxjvnCyxycm9o5q+i7XKwEaxd//y4KuQ92N9T/ygJJQaMkz
	 Jh1K/2DlB/7mCYN1+zY5r7wSnumZVT0YJBLxpEUu0lqT/d0fMY9G3lYxw/MpQtbKdxB++
	 bIYMeyB+9NYDs6b81xz/bjsXi9UWQ7JDj1sFH08WZnDg3yoctfFKXGpSUhR5CcyCwf1D+
	 BPISrqvL175JWXPu4+ReQWjKVYp6jL7qeR6iZb1lLRbua408viSBXgYAJmw/6ePAzE7bK
	 SUZOgGH5n0zpIjORpOyQGWnTosstkIOVzOeyA6ooGbPEUp392GM/KyZE52p7pN7LLoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3W2UOl1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C299B606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 14:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3W2UOl1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53C0C1F000DA;
	Thu, 31 Dec 2026 14:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728716;
	bh=bXaXdplgdbgdi89xNOaPdawFQjGm31Z7iYCJ//IcSO0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=H3W2UOl1sYzg0zhXVoCE1k6a/cqN7LE/0yZHr2cUb56Tk/wkoXB0HH5rz3tGnbO7q
	 /m6r30AaTa17UNThm59ufMGeUcgY6w7i7Xpv1yIJoA/BxWvn7zMnw9z0WmAshdGznA
	 efaMdRNyHYd/9y1K0TTdff+09go963g9pFbnLvm9RdrbTMXvU82GBVBit8jjaeSyda
	 wvkRP3zHiiV5KLRVgbnD+kEtTyJP+CMPeJIdrtmpqFPZuGaVouuUGeLUkbcS6nR2us
	 mD+rg6Sl3PKr5EUPCUU3djI8OlIdpdnAcjVyZumP6FFl076YtRLODtqyGSgPKlYyb3
	 xgP4hWFw7zS5g==
Message-ID: <sashiko-outbox-294017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: refuse to set REPARSE_POINT via
 system.ntfs_attrib
Reply-To: sashiko-reviews@lists.linux.dev
To: dontbalabala@gmail.com, ntfs@lists.linux.dev
In-Reply-To: <6b366992.afee3263.5784d.7508@mx.google.com>
References: <6b366992.afee3263.5784d.7508@mx.google.com>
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
Date: Thu, 31 Dec 2026 14:51:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ntfs: ntfs_validate_fattr() allows clearing REPARSE_POINT,
  corrupting metadata
--

commit 8fa8c13a025d3f7c1d85f33996212124ce3f7701
Author: Minghui.Qi <dontbalabala@gmail.com>

ntfs: refuse to set REPARSE_POINT via system.ntfs_attrib

This commit updates ntfs_validate_fattr() to reject setting
FILE_ATTR_REPARSE_POINT via system.ntfs_attrib when the inode does not
already have that flag set.

> diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
> index c3066941f37ce..95c1bdf1c08b0 100644
> --- a/fs/ntfs/ea.c
> +++ b/fs/ntfs/ea.c
> @@ -900,6 +900,17 @@ static int ntfs_validate_fattr(struct ntfs_inode *ni=
, __le32 fattr)
>  	if (NInoWofCompressed(ni) && ((ni->flags ^ fattr) & wof_flags))
>  		return -EPERM;
> =20
> +	/*
> +	 * The driver cannot create a $REPARSE_POINT attribute, so the flag can
> +	 * only be set on an inode that already is a reparse point.  Without the
> +	 * attribute ntfs_read_locked_inode() treats the inode as corrupt and
> +	 * every lookup of it fails with -ENOENT from the next mount on,
> +	 * including the lookup needed to clear the flag again.
> +	 */
> +	if ((fattr & FILE_ATTR_REPARSE_POINT) &&
> +	    !(ni->flags & FILE_ATTR_REPARSE_POINT))
> +		return -EINVAL;
> +
>  	return 0;
>  }

[Severity: High]
Should clearing FILE_ATTR_REPARSE_POINT also be rejected here?

ntfs_setxattr() only overwrites ni->flags; it does not remove the
AT_REPARSE_POINT attribute or the $Extend/$Reparse index entry, and this
patch makes clearing the flag irreversible via system.ntfs_attrib.

When an unprivileged user clears the flag on an owned reparse inode and
unlinks it, ntfs_delete() -> ntfs_delete_reparse_index() returns early
because FILE_ATTR_REPARSE_POINT is clear.  This permanently leaks a
dangling MFT reference in $Extend/$Reparse.

Reloading a WSL FIFO after clearing the flag also corrupts vi->i_mode:
ntfs_read_locked_inode() loads S_IFFIFO from $LXMOD, skips
ntfs_parse_reparse(), and ORs S_IFREG onto vi->i_mode, leaving an invalid
S_IFMT (0110000) paired with regular file ops.

Checking (ni->flags ^ fattr) & FILE_ATTR_REPARSE_POINT, like the wof_flags
check above, would prevent changing the bit in either direction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6b366992.afee3263.5=
784d.7508@mx.google.com?part=3D1
