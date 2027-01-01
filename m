Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781954;
	b=jmh1LbgGkNjk++UT4LihmQAJ0hH+FS+UKkYjgk5aihF8zvisjntYjba54u/bXiQvebAT
	 o8h8V2f0naD4RHaWc31hdQSaFUJp+OKMtnWq+7ofCUjHFp8bLzTazLx3zaUDbdi7x4bQu
	 87MnUDaPSb9qQMsos9S13Gcyh8D3o1+5Xkl9zPk3pgz7SQL0zckseMB3LmnYzNoc1EGer
	 kJ+1OApMcVa/R62psDh8c84VTkhenmTJrXckWjKd1RqqT6AIBJgTiE7uyZA0c6UUMbjm1
	 wfGWtZPRttH4FROZIYMQ9+gBtpTY1YfDZ/sKZpc8Eohlvvow9GZZkX6KMH/ww4uouPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2dSdNmxFillHecSOHyuVTu9PA1p5Ncl/NinUdi5kGi0=;
	b=AGYHzuSEITuafcoiWH6xBra15FCUoKTvKaYxcEOxHuGOjOB9ebe6FUIHJYemEf78qD9f
	 VvDc9yHjnRoVqM7/ChIHry613WSW10uR4gdVL5JTPZSVVlzhVvoXtXsTY0RQZkGYm+KAj
	 KBrtJ+SR4vwVw3Kj6FG6+CTN9dEF5tBhS+SIIS106UPdYQ6YP33NADQUoUWPMIgMcNZOq
	 MvpRhZKAX+I7yHP2suedtb856lj0bK+qDGzhZ97TPs+pc+ESQlh3GyoECqFzRBNG+WhId
	 cjTWkvapdVuuS0lVAo7IXdcn9Bc6jXIPOAsK7cY8NfIh+sGZCEpDGorn+aQnbYz/v5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZjBgx7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75B0606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 05:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZjBgx7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 994661F000C4;
	Fri,  1 Jan 2027 05:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798781954;
	bh=2dSdNmxFillHecSOHyuVTu9PA1p5Ncl/NinUdi5kGi0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IZjBgx7hpMchiPnb5KODhnLJ1+4AlRVWVZxuhW8zn+b3/AUuubXZzqesEtzDAEER+
	 ZzPuFbNam8FD1CNrdIZRDkUPG3TVh3XZ+NuFxmvLMcm05ihb09YGbL0YmvlmVuL7gd
	 7cUZDFIVVj5umAZEgrZRoKeELX++/YPME5UWrNtqslsjgzTC2WJVxGr1ft7s1rU/nQ
	 i/Bd4pT7idEyubFzLtqqIwoMrV8A+OFVJHUJYvgEB4Isw1N1jJrOaUWdELtknM/+iW
	 D8Tlg+Jyo2o8aprDx9zx1hyaupNXVbCqSc2zcvCH2BqLkw0YBUQfjF4J0S6Y7RkAt4
	 6+Qt5YuvJXs+g==
Message-ID: <sashiko-outbox-294519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: refuse to change REPARSE_POINT via
 system.ntfs_attrib
Reply-To: sashiko-reviews@lists.linux.dev
To: dontbalabala@gmail.com, ntfs@lists.linux.dev
In-Reply-To: <6b37398f.2d239900.2fb1b2.70a0@mx.google.com>
References: <6b366992.afee3263.5784d.7508@mx.google.com>
 <6b37398f.2d239900.2fb1b2.70a0@mx.google.com>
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
Date: Fri, 01 Jan 2027 05:39:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: inaccurate ntfs_validate_fattr() comment and commit
  message
--

commit 30825a24f2d2585bc8b55dce4ffaa0d6138abb42
Author: dontbalabala@gmail.com <dontbalabala@gmail.com>

ntfs: refuse to change REPARSE_POINT via system.ntfs_attrib

This commit updates ntfs_validate_fattr() to reject attempts to set or clear
FILE_ATTR_REPARSE_POINT via the system.ntfs_attrib extended attribute.

> diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
> index c3066941f37ce..07a0694722ba8 100644
> --- a/fs/ntfs/ea.c
> +++ b/fs/ntfs/ea.c
> @@ -900,6 +900,19 @@ static int ntfs_validate_fattr(struct ntfs_inode *ni=
, __le32 fattr)
>  	if (NInoWofCompressed(ni) && ((ni->flags ^ fattr) & wof_flags))
>  		return -EPERM;
> =20
> +	/*
> +	 * The driver cannot create or destroy a $REPARSE_POINT attribute,
> +	 * so the flag may only be set on an inode that already is a
> +	 * reparse point and may not be cleared on one that is.  Setting it
> +	 * without the attribute makes ntfs_read_locked_inode() treat the
> +	 * inode as corrupt from the next mount on; clearing it on a real
> +	 * reparse point leaves the attribute and its index entry behind,
> +	 * and the inode is then classified as a plain file or directory
> +	 * with i_mode taken from those leftovers.
> +	 */
> +	if ((ni->flags ^ fattr) & FILE_ATTR_REPARSE_POINT)
> +		return -EINVAL;
> +
>  	return 0;
>  }

[Severity: Low]
Are the comment and commit message accurate about how i_mode is corrupted
when FILE_ATTR_REPARSE_POINT is cleared?  When that flag is clear,
ntfs_read_locked_inode() skips ntfs_parse_reparse() and never reads
$REPARSE_POINT or $Extend/$Reparse.

Instead, mode 0110644 on a WSL FIFO comes from ntfs_ea_get_wsl_inode()
loading S_IFIFO | 0644 from the $LXMOD EA before ntfs_read_locked_inode()
ORs in S_IFREG.

The comment also states the driver cannot create or destroy a
$REPARSE_POINT attribute, whereas fs/ntfs/reparse.c does create
(ntfs_set_ntfs_reparse_data()) and unindex (ntfs_delete_reparse_index())
reparse points; only the system.ntfs_attrib xattr path cannot.

In addition, the commit message states that any change of
FILE_ATTRIBUTE_REPARSE_POINT via system.ntfs_attrib fails with -EINVAL,
but WOF-compressed files hit the preceding NInoWofCompressed(ni) check
and return -EPERM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6b37398f.2d239900.2=
fb1b2.70a0@mx.google.com?part=3D1
